package newFunc.fairRace
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.TweenControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.utils.ByteArray;
   import func.ThirteenHours.ThirteenHoursControl;
   import func.mission.MissionModule;
   import func.specialReward.SpecialRewardControl;
   import net.BufferFactory;
   import net.SendData;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.DateManage;
   
   public class FairRaceControl implements ITween
   {
      
      private static var m_instance:FairRaceControl;
      
      public var m_alert:Boolean = false;
      
      private var m_panel:FairRaceMainPanel;
      
      private var m_rankPanel:FairRaceRankPanel;
      
      private var m_rewardPanel:FairRaceREPanel;
      
      public var status:int = 0;
      
      public var winRate:int = 0;
      
      public var score:int = 0;
      
      public var totalCount:int = 0;
      
      public var dropCount:int = 0;
      
      private var m_cdTime:int;
      
      private var packList:Array = [];
      
      public var taskList:Array = [];
      
      public var shopList:Array = [];
      
      public var shopIsUpper:Array = [];
      
      public var rankList:Array = [];
      
      public var soulSkillList:Array = [];
      
      public var taskCFGList:Array;
      
      public var needTips:int;
      
      public var leftDay:int;
      
      public var round:int;
      
      public var roundScore:int;
      
      public var scoreExchange:int;
      
      public var weekProgress:int;
      
      public var weekRewardCount:int;
      
      public var scoreWeek:int;
      
      public var jungong:int;
      
      public var currentId:int;
      
      public var pk2CompeteStatus:Boolean;
      
      public var pk3CompeteStatus:Boolean;
      
      public var leftRoleId:int;
      
      public var leftOrbmentSkillId:int;
      
      public var rightRoleId:int;
      
      public var rightOrbmentSkillId:int;
      
      private var m_deltaTime:int = 0;
      
      public var leftFairRaceSoulPanel:PKFairRaceSoulPanel;
      
      public var rightFairRaceSoulPanel:PKFairRaceSoulPanel;
      
      public var m_leftFairRaceSoulList:Array = [];
      
      public var m_rightFairRaceSoulList:Array = [];
      
      private var m_leftFairRaceSoulListState:Array = [];
      
      private var m_rightFairRaceSoulListState:Array = [];
      
      private var m_leftFairRaceSoulIndex:int = 1;
      
      private var m_rightFairRaceSoulIndex:int = 1;
      
      public var m_round:int = 1;
      
      private var m_last_hour:* = 0;
      
      public var exchangeList:Array = [];
      
      public var exchangeData:Array;
      
      private var m_soulTeam:Array = [0,0,0];
      
      private var m_soulCache:Array = [];
      
      public function FairRaceControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : FairRaceControl
      {
         if(!m_instance)
         {
            m_instance = new FairRaceControl();
         }
         return m_instance;
      }
      
      private static function checkOpenWeekDay() : Boolean
      {
         var _loc2_:Date = DateManage.getInstance().getTime();
         var _loc1_:int = _loc2_.dayUTC;
         switch(_loc1_)
         {
            case 0:
            case 1:
            case 3:
            case 5:
               return true;
            default:
               return false;
         }
      }
      
      private function initTaskCfg() : void
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         this.taskCFGList = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propBalancePkChest");
         for each(_loc3_ in _loc1_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = int(_loc3_["ID"]);
               this.taskCFGList[_loc2_] = _loc3_;
            }
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function openPanel() : void
      {
         FairRaceSend.sendGetFairRaceSoulSkill(GameData.me.slotID,this.leftDay);
         if(!this.taskCFGList)
         {
            initTaskCfg();
         }
         if(!m_panel)
         {
            m_panel = new FairRaceMainPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            FairRaceSend.sendGetFairRaceInfo();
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
         MissionModule.getInstance().hideMissionListPanel();
      }
      
      public function updatePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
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
            _loc6_ = "恭喜你在竞技场中获得了宝箱，开启后获得以下物品：";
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
      
      public function openRankPanel() : void
      {
         if(!m_rankPanel)
         {
            m_rankPanel = new FairRaceRankPanel();
         }
         if(!m_rankPanel.isPopUp)
         {
            m_rankPanel.show();
            FairRaceSend.sendGetFairRaceRankInfo();
         }
      }
      
      public function openRewardPanel() : void
      {
         if(!m_rewardPanel)
         {
            m_rewardPanel = new FairRaceREPanel();
         }
         if(!m_rewardPanel.isPopUp)
         {
            m_rewardPanel.show();
            FairRaceSend.sendGetFairRaceRewardInfo();
         }
      }
      
      public function requestgetReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28934);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public function requestShopItem(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(28932);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public function initExchangeCfg() : void
      {
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         this.exchangeData = [];
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propBalanceExChangeItem");
         for each(_loc4_ in _loc2_)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc5_ = int(_loc4_["ExchId"]);
               _loc1_ = shopIsUpper;
               _loc3_ = 0;
               while(_loc3_ < shopIsUpper.length)
               {
                  if(_loc5_ == shopIsUpper[_loc3_])
                  {
                     this.exchangeData.push(_loc4_);
                  }
                  _loc3_++;
               }
            }
         }
         this.exchangeData.sort(compareShop);
      }
      
      public function updateTaskPanel() : void
      {
         if(m_rewardPanel && m_rewardPanel.isPopUp)
         {
            m_rewardPanel.update();
            m_rewardPanel.updateData();
         }
      }
      
      public function updateShopPanel() : void
      {
         if(m_rewardPanel && m_rewardPanel.isPopUp)
         {
            m_rewardPanel.update();
            m_rewardPanel.updateShop();
         }
      }
      
      public function updateRankData() : void
      {
         if(this.m_rankPanel && this.m_rankPanel.isPopUp)
         {
            this.m_rankPanel.update();
         }
      }
      
      public function updateSoulSkill() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.updateSoulSkill();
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
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         m_deltaTime += param1;
         if(m_deltaTime >= 1000)
         {
            if(checkOpenTime())
            {
               TopButtonControl.getInstance().addDynamicBtn(80);
            }
            else
            {
               TopButtonControl.getInstance().removeDynamicButton(80);
            }
            _loc2_ = int(DateManage.getInstance().getCheckedTime().hoursUTC);
            if(_loc2_ == 22 && m_last_hour != 22)
            {
               SpecialRewardControl.getInstance().updateCount(119,ThirteenHoursControl.getInstance().m_canSignToday > 0);
               m_last_hour = 22;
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
      
      public function getTempOrbmentSkillId(param1:int) : int
      {
         if(param1 == this.leftRoleId)
         {
            return this.leftOrbmentSkillId;
         }
         if(param1 == this.rightRoleId)
         {
            return this.rightOrbmentSkillId;
         }
         return 0;
      }
      
      public function clearTempSoulOrbmentSkill() : void
      {
         this.leftOrbmentSkillId = 0;
         this.leftRoleId = 0;
         this.rightOrbmentSkillId = 0;
         this.rightRoleId = 0;
      }
      
      public function set cdTime(param1:int) : void
      {
         m_cdTime = param1;
      }
      
      public function get cdTime() : int
      {
         return m_cdTime;
      }
      
      public function getFairRaceSoulList() : Array
      {
         var _loc3_:SoulSlotData = null;
         var _loc2_:int = 0;
         var _loc1_:Array = [0,0,0];
         _loc2_ = 0;
         while(_loc2_ < m_soulTeam.length)
         {
            _loc3_ = SoulModel.getInstance().getSoul(m_soulTeam[_loc2_]);
            if(_loc3_)
            {
               _loc1_[_loc2_] = _loc3_.itemId;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function get soulTeam() : Array
      {
         return m_soulTeam;
      }
      
      public function get soulCache() : Array
      {
         return m_soulCache;
      }
      
      public function saveSoulTeam(param1:Boolean = false) : void
      {
         m_soulTeam = m_soulCache;
         updatePanelData(param1);
         m_panel.updateSoulInfo();
         m_panel.updateSoulSkill();
      }
      
      public function updatePanelData(param1:Boolean = false) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
            if(param1)
            {
               m_panel.changeSuccess();
            }
         }
      }
      
      public function resetSoulCache() : void
      {
         m_soulCache = [0,0,0];
      }
      
      public function updateSoulCache(param1:int, param2:int) : void
      {
         m_soulCache[param2 - 1] = param1;
      }
      
      public function checkCanChange() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_soulCache.length)
         {
            if(m_soulCache[_loc1_] == 0)
            {
               PromptControl.getInstance().autoDestroyText("出战阵容需要3个武魂");
               return false;
            }
            _loc1_++;
         }
         return true;
      }
      
      public function checkFairSoul() : Boolean
      {
         var _loc1_:int = int(SoulModel.getInstance().getCurSoulId());
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(_loc1_);
         if(_loc2_.ball.soulBallLv < 100)
         {
            PromptControl.getInstance().autoDestroyText("需要武魂等级100级");
            return undefined;
         }
         return true;
      }
      
      public function checkCanWar(param1:SoulSlotData) : Boolean
      {
         var _loc4_:SoulSlotData = null;
         var _loc5_:SoulSlotXmlData = null;
         var _loc3_:int = 0;
         var _loc2_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(param1.itemId);
         _loc3_ = 0;
         while(_loc3_ < m_soulCache.length)
         {
            if(m_soulCache[_loc3_] > 0)
            {
               _loc4_ = SoulModel.getInstance().getSoul(m_soulCache[_loc3_]);
               if(_loc4_)
               {
                  _loc5_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc4_.itemId);
                  if(_loc4_ && _loc4_.itemId == param1.itemId)
                  {
                     return false;
                  }
               }
            }
            _loc3_++;
         }
         return true;
      }
      
      public function getCanSelectOrder() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_soulCache.length)
         {
            if(m_soulCache[_loc2_] == 0)
            {
               _loc1_ = _loc2_ + 1;
               break;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getSlotOrder(param1:int) : int
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_soulTeam.length)
         {
            if(m_soulTeam[_loc2_] == param1)
            {
               return _loc2_ + 1;
            }
            _loc2_++;
         }
         return 0;
      }
      
      public function checkWillEnd() : Boolean
      {
         var _loc2_:Date = DateManage.getInstance().getTime();
         var _loc5_:int = _loc2_.fullYear;
         var _loc1_:int = _loc2_.month;
         trace("当前时间" + _loc5_ + "=" + _loc1_);
         if(_loc1_ == 11)
         {
            _loc1_ = 0;
            _loc5_ += 1;
         }
         else
         {
            _loc1_ += 1;
         }
         _loc1_ += 1;
         var _loc3_:String = _loc5_ + "/" + _loc1_ + "/" + "1 0:0:0";
         var _loc4_:Number = Number(DateManage.getInstance().getTimeByStr(_loc3_));
         trace("当前时间 endTime " + _loc4_);
         if(_loc4_ - _loc2_.time < 259200000 && this.m_panel && this.m_panel.isPopUp)
         {
            return true;
         }
         return false;
      }
      
      public function updateFairRaceSoulPanel(param1:Array, param2:Array, param3:int, param4:PKFairRaceSoulPanel) : void
      {
         var _loc5_:Array = null;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         if(m_round > 0 && param1)
         {
            _loc5_ = [];
            _loc7_ = 0;
            _loc6_ = 0;
            while(_loc6_ < param1.length)
            {
               if(_loc6_ != m_round - 1)
               {
                  _loc5_.push([param1[_loc6_],_loc7_]);
               }
               _loc6_++;
            }
            param4.setSoul(_loc5_,param2);
         }
      }
      
      public function setLeftFairRaceSoulList(param1:Array, param2:Array) : void
      {
         m_leftFairRaceSoulList = param1;
         m_leftFairRaceSoulListState = param2;
         initFairRaceSoulPanel();
         updateFairRaceSoulPanel(m_leftFairRaceSoulList,m_leftFairRaceSoulListState,m_leftFairRaceSoulIndex,leftFairRaceSoulPanel);
      }
      
      public function setRightFairRaceSoulList(param1:Array, param2:Array) : void
      {
         m_rightFairRaceSoulList = param1;
         m_rightFairRaceSoulListState = param2;
         initFairRaceSoulPanel();
         updateFairRaceSoulPanel(m_rightFairRaceSoulList,m_rightFairRaceSoulListState,m_rightFairRaceSoulIndex,rightFairRaceSoulPanel);
      }
      
      public function setFairRaceSoulIndex(param1:int, param2:int) : void
      {
         m_leftFairRaceSoulIndex = param1;
         m_rightFairRaceSoulIndex = param2;
         initFairRaceSoulPanel();
         updateFairRaceSoulPanel(m_leftFairRaceSoulList,m_leftFairRaceSoulListState,m_leftFairRaceSoulIndex,leftFairRaceSoulPanel);
         updateFairRaceSoulPanel(m_rightFairRaceSoulList,m_rightFairRaceSoulListState,m_rightFairRaceSoulIndex,rightFairRaceSoulPanel);
      }
      
      public function setFairRaceRoundIndex(param1:int) : void
      {
         m_round = param1;
      }
      
      public function initFairRaceSoulPanel() : void
      {
         if(!leftFairRaceSoulPanel)
         {
            leftFairRaceSoulPanel = new PKFairRaceSoulPanel(true);
            leftFairRaceSoulPanel.y = 90;
            leftFairRaceSoulPanel.x = 10;
            rightFairRaceSoulPanel = new PKFairRaceSoulPanel();
            rightFairRaceSoulPanel.y = 90;
            rightFairRaceSoulPanel.x = 910;
         }
      }
      
      public function showFairRaceSoulPanel(param1:Boolean) : void
      {
         initFairRaceSoulPanel;
         leftFairRaceSoulPanel.setEnable(param1);
         rightFairRaceSoulPanel.setEnable(param1);
      }
      
      private function compare(param1:Array, param2:Array) : int
      {
         return param2[1] - param1[1];
      }
      
      private function compareShop(param1:Object, param2:Object) : int
      {
         return param1["Sort"] - param2["Sort"];
      }
   }
}

