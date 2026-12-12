package func.BeastRace
{
   import animation.ITween;
   import cfg.staticCFG;
   import control.TweenControl;
   import control.compete.CompeteModule;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import data.ServerList;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import net.protocol.beastRace.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public class BeastRaceControl implements ITween
   {
      
      private static var m_instance:BeastRaceControl;
      
      private var m_panel:BeastRacePanel;
      
      public var matching:Boolean = false;
      
      private var m_packId:int = 0;
      
      public var packList:Array = [];
      
      private var m_winRate:int;
      
      private var m_dropCount:int;
      
      private var m_cdTime:int;
      
      private var m_warTime:int;
      
      private var m_send:Boolean;
      
      private var m_totalCount:int = 0;
      
      private var m_deltaTime:int = 0;
      
      public var dropCount:int = 0;
      
      public var pk2CompeteStatus:Boolean;
      
      public var pk3CompeteStatus:Boolean;
      
      public var myRank:int = 0;
      
      public var rankList:Array = [];
      
      public var normalRewardStatusList:Array = [];
      
      public var myScore:int;
      
      public var myTitle:int;
      
      public var stage:int;
      
      public var stageType:int;
      
      public function BeastRaceControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      private static function checkOpenWeekDay() : Boolean
      {
         var _loc2_:Date = DateManage.getInstance().getTime();
         var _loc1_:int = _loc2_.dayUTC;
         switch(_loc1_ - 2)
         {
            case 0:
            case 2:
            case 4:
               return true;
            default:
               return false;
         }
      }
      
      public static function getInstance() : BeastRaceControl
      {
         if(!m_instance)
         {
            m_instance = new BeastRaceControl();
         }
         return m_instance;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         m_deltaTime += param1;
         if(m_deltaTime >= 1000)
         {
            if(checkOpenWeekDay() && checkOpenTime())
            {
               TopButtonControl.getInstance().addDynamicBtn(76);
            }
            else
            {
               TopButtonControl.getInstance().removeDynamicButton(76);
            }
            m_deltaTime = 0;
         }
      }
      
      public function checkOpenTime() : Boolean
      {
         var _loc2_:Date = DateManage.getInstance().getTime();
         var _loc1_:String = _loc2_.fullYear + "/" + (_loc2_.monthUTC + 1) + "/" + _loc2_.date;
         var _loc3_:Boolean = !DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 10:00:00");
         var _loc5_:Boolean = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 13:00:00"));
         var _loc4_:Boolean = !DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 20:00:00");
         var _loc6_:Boolean = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 23:00:00"));
         if((_loc3_ || _loc5_) && (_loc4_ || _loc6_))
         {
            return false;
         }
         return true;
      }
      
      public function destroy() : void
      {
      }
      
      public function set totalCount(param1:int) : void
      {
         this.m_totalCount = param1;
      }
      
      public function get totalCount() : int
      {
         return this.m_totalCount;
      }
      
      public function refreshBeastInfo() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            m_panel.refreshBeast();
         }
      }
      
      public function openBeastRacePanel(param1:int = 1) : void
      {
         if(SoulModel.getInstance().getSoul(GameData.me.slotID).ball.beastSlot == 0)
         {
            PromptControl.getInstance().autoDestroyText("当前出战武魂没有认主天命兽");
            return;
         }
         if(!m_panel)
         {
            m_panel = new BeastRacePanel();
         }
         if(m_panel && !m_panel.isPopUp)
         {
            m_panel.show();
         }
         if(!pk2CompeteStatus)
         {
            pk2CompeteStatus = staticCFG.isPK2Compete;
         }
         staticCFG.isPK2Compete = false;
         if(!pk3CompeteStatus)
         {
            pk3CompeteStatus = staticCFG.isPK3Compete;
         }
         staticCFG.isPK3Compete = false;
         getBeastRaceInfo();
      }
      
      public function getBeastRaceInfo() : void
      {
         Send.sendGetBeastRaceInfo();
         Send.sendGetBeastRaceStageInfo();
         Send.sendGetBeastRaceRankInfo();
      }
      
      public function set channel(param1:int) : void
      {
         m_channel = param1;
      }
      
      public function get channel() : int
      {
         return m_channel;
      }
      
      public function closePKRacePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function set winRate(param1:int) : void
      {
         m_winRate = param1;
         GameData.me.beastWinRate = param1;
      }
      
      public function get winRate() : int
      {
         return m_winRate;
      }
      
      public function set cdTime(param1:int) : void
      {
         m_cdTime = param1;
      }
      
      public function get cdTime() : int
      {
         return m_cdTime;
      }
      
      private function compare(param1:Array, param2:Array) : int
      {
         return param2[1] - param1[1];
      }
      
      public function setRewardBox(param1:int) : void
      {
         this.packList.push(param1);
      }
      
      public function showBoxRewardTip() : void
      {
         var _loc1_:Array = null;
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc6_:String = null;
         var _loc2_:int = 0;
         var _loc4_:PackRewardConfigDataItem = null;
         var _loc3_:int = 0;
         if(this.packList && this.packList.length > 0)
         {
            _loc1_ = [];
            _loc6_ = "恭喜你在战场中获得了宝箱，开启后获得以下物品：";
            _loc5_ = new PromptMsgCanCallBack(_loc6_,"任务奖励",3);
            _loc5_.yesLabel = "确认";
            _loc2_ = 0;
            while(_loc2_ < this.packList.length)
            {
               m_packId = this.packList[_loc2_];
               if(m_packId > 0)
               {
                  _loc4_ = PackRewardConfigData.getInstance().getItem(m_packId);
                  if(_loc4_ && _loc4_.rawList && _loc4_.rawList.length > 0)
                  {
                     _loc3_ = 0;
                     while(_loc3_ < _loc4_.rawList.length)
                     {
                        _loc5_.pustProp(_loc4_.rawList[_loc3_]);
                        _loc3_++;
                     }
                  }
               }
               _loc2_++;
            }
            PromptWindowControl.getInstance().prompt(_loc5_,false);
            this.packList = [];
         }
      }
      
      public function updateNormalRewardStatus() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateNormalRewardStatus();
         }
      }
      
      public function checkDropLine() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:String = "你今天掉线次数过多，严重影响了他人的游戏体验，请明天再来。";
         if(dropCount >= 5)
         {
            PromptControl.getInstance().autoDestroyText(_loc2_);
            return true;
         }
         if(dropCount >= 3)
         {
            _loc2_ = "你频繁掉线次数较多，影响了他人的游戏体验，请休息";
            _loc1_ = m_cdTime - DateManage.getInstance().getTime().time / 1000;
            if(_loc1_ > 0)
            {
               _loc2_ = _loc2_ + _loc1_ + "秒后再试。";
               PromptControl.getInstance().autoDestroyText(_loc2_);
               return true;
            }
         }
         return false;
      }
      
      public function updatePanelData(param1:Boolean = false) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateData();
         }
      }
      
      public function updateRacePanelData() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateRaceData();
         }
         if(!m_signPop)
         {
            this.checkAutoSignPop();
         }
      }
      
      public function checkRacePanelPop() : Boolean
      {
         return m_panel && m_panel.isPopUp;
      }
      
      public function updateData() : void
      {
         if(m_panel)
         {
            m_panel.readyToUpdateWhenMainData();
         }
      }
      
      public function updateRankData() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateRankData();
            m_panel.updateData();
         }
      }
      
      public function createRoomSuccess() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.startMatch();
         }
      }
      
      public function matchSuccess() : void
      {
         if(m_panel)
         {
            m_panel.matchSuccess();
         }
      }
      
      public function sendJSON(param1:int = 1) : void
      {
         if(m_send)
         {
            return;
         }
         var _loc3_:String = "负";
         if(param1 == 0)
         {
            _loc3_ = "胜";
         }
         var _loc2_:Array = new Array({
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "server":CommonUtils.getServerDesc(),
            "soulDetail":getBattleSoulDetail(),
            "winRate":m_winRate / 100 + "%",
            "fightType":RoomControl.getInstance().stateData.roomType,
            "fightid":ServerList.gameserToken,
            "date":DateManage.getInstance().getReportTime().time,
            "result":_loc3_,
            "roomId":CompeteModule.getInstance().getFightId().toString()
         });
         ReportLogUtils.send(_loc2_,"beastRaceResult");
      }
      
      public function getBattleSoulDetail() : String
      {
         var _loc6_:SoulSlotData = null;
         var _loc1_:String = null;
         var _loc2_:String = null;
         var _loc4_:PropBaseData = null;
         var _loc5_:String = null;
         var _loc3_:String = "";
         _loc6_ = SoulModel.getInstance().getSoul(GameData.me.slotID);
         _loc3_ = "";
         if(_loc6_)
         {
            if(_loc6_.ball.beastId > 0)
            {
               _loc1_ = _loc6_.ball.name;
               if(_loc6_.slotId == GameData.me.slotID)
               {
                  _loc1_ = "出战·" + _loc1_;
               }
               _loc2_ = "";
               _loc4_ = GameData.g_propList.getProp(_loc6_.ball.beastId);
               if(_loc4_)
               {
                  _loc2_ = ":" + _loc4_.name;
               }
               _loc5_ = _loc2_ + "(等级:" + _loc6_.ball.beastLvl + ",资质:" + _loc6_.ball.beastAbility + ")";
               _loc3_ = _loc1_ + _loc5_ + ",";
            }
         }
         return _loc3_;
      }
   }
}

