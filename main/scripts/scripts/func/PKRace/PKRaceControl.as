package func.PKRace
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
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import func.PKRace.rank.PKRaceRankPanel;
   import func.PKRace.recordRank.PKRaceRecordRankPanel;
   import net.protocol.pkWheel.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.newGuide.NewGuideControl;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   import utils.SharedUtilRoot;
   
   public class PKRaceControl implements ITween
   {
      
      public static const STAGE_NONE:int = 0;
      
      public static const STAGE_SIGNUP:int = 1;
      
      public static const STAGE_PRELIMINARY:int = 2;
      
      public static const STAGE_GROUP:int = 3;
      
      public static const STAGE_32TEAM:int = 4;
      
      public static const STAGE_FINALS:int = 5;
      
      public static const STAGE_OVER:int = 6;
      
      private static var m_instance:PKRaceControl;
      
      private var m_panel:PKRacePanel;
      
      private var m_soulTeam:Array = [0,0,0];
      
      private var m_soulCache:Array = [];
      
      public var matching:Boolean = false;
      
      public var leftWarSoulPanel:PKRaceWarSoulPanel;
      
      public var rightWarSoulPanel:PKRaceWarSoulPanel;
      
      private var m_leftSoulList:Array = [];
      
      private var m_rightSoulList:Array = [];
      
      private var m_leftSoulIndex:int = 1;
      
      private var m_rightSoulIndex:int = 1;
      
      private var m_mySoulIndex:int = 1;
      
      private var m_packId:int = 0;
      
      private var m_winRate:int;
      
      private var m_dropCount:int;
      
      private var m_cdTime:int;
      
      private var m_warTime:int;
      
      private var m_send:Boolean;
      
      private var m_roundDetailList:Array = [];
      
      private var m_totalCount:int = 0;
      
      private var m_selectLvl:int = 100;
      
      private var m_deltaTime:int = 0;
      
      private var m_minTime:int = 0;
      
      private var m_banSoulList:Array = [];
      
      private var m_myVoteList:Array = [];
      
      private var m_voteSoulList:Array = [];
      
      private var m_selectVoteList:Array = [];
      
      public var pkBanSoulList:Array = [];
      
      public var pkMyVoteList:Array = [];
      
      public var pkVoteSoulList:Array = [];
      
      public var pkSelectVoteList:Array = [];
      
      public var curMode:int;
      
      public var nextMode:int;
      
      private var m_channel:int = 1;
      
      private var m_signPop:Boolean;
      
      public var pk2CompeteStatus:Boolean;
      
      public var pk3CompeteStatus:Boolean;
      
      private var m_rankPanel:PKRaceRankPanel;
      
      public var normalRewardStatusList:Array = [];
      
      public var currStage:int = 0;
      
      public var score:int = 0;
      
      public var sign:Boolean;
      
      public var myRank:int = 0;
      
      public var rankRewardList:Array = [];
      
      public var scoreRankList:Array = [];
      
      public var groupMatchList:Array = [];
      
      public var groupRankList:Array = [];
      
      public var eliminateList:Array = [];
      
      public var finalList:Array = [];
      
      public var finalRankList:Array = [];
      
      private var m_recordRank:PKRaceRecordRankPanel;
      
      public function PKRaceControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw Error("单例");
         }
         var _loc1_:String = SharedUtilRoot.read("WHEEL_LEVEL_" + GameData.me.id);
         if(_loc1_)
         {
            m_selectLvl = int(_loc1_);
         }
      }
      
      public static function getInstance() : PKRaceControl
      {
         if(!m_instance)
         {
            m_instance = new PKRaceControl();
         }
         return m_instance;
      }
      
      public function initSoulPanel() : void
      {
         if(!leftWarSoulPanel)
         {
            leftWarSoulPanel = new PKRaceWarSoulPanel(true);
            leftWarSoulPanel.y = 83;
            leftWarSoulPanel.x = -7;
            rightWarSoulPanel = new PKRaceWarSoulPanel();
            rightWarSoulPanel.y = 83;
            rightWarSoulPanel.x = 900;
         }
      }
      
      public function showWarSoulPanel(param1:Boolean) : void
      {
         initSoulPanel();
         leftWarSoulPanel.setEnable(param1);
         rightWarSoulPanel.setEnable(param1);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:Date = null;
         var _loc2_:String = null;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         m_deltaTime += param1;
         if(m_deltaTime >= 1000)
         {
            if(currStage > 1 && currStage < 6)
            {
               _loc3_ = DateManage.getInstance().getTime();
               _loc2_ = _loc3_.fullYear + "/" + (_loc3_.monthUTC + 1) + "/" + _loc3_.date;
               _loc4_ = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc2_ + " 20:00:00"));
               _loc5_ = !DateManage.getInstance().checkPassTimeByStr(_loc2_ + " 22:00:00");
               if(_loc4_ && _loc5_)
               {
                  TopButtonControl.getInstance().addDynamicBtn(63);
                  refreshResultData();
               }
               else
               {
                  TopButtonControl.getInstance().removeDynamicButton(63);
               }
            }
            m_deltaTime = 0;
         }
      }
      
      public function refreshResultData() : void
      {
         m_minTime += 1;
         if(m_minTime >= 60)
         {
            if(checkEnterGroup() || (currStage == 4 || currStage == 5))
            {
               if(m_panel && m_panel.isPopUp && channel == 2)
               {
                  Send.sendGetWheelGroupMatchInfo(this.currStage);
                  Send.sendGetWheelBaseInfo();
               }
            }
            m_minTime = 0;
         }
      }
      
      public function checkAutoSignPop() : void
      {
         if(!m_signPop && !NewGuideControl.getInstance().isInGuide())
         {
            if(currStage == 1 && !sign)
            {
               if(GameData.me.level > 1)
               {
                  this.openPKRacePanel(2);
               }
            }
            m_signPop = true;
         }
      }
      
      public function destroy() : void
      {
      }
      
      public function set mySoulIndex(param1:int) : void
      {
         m_mySoulIndex = param1;
      }
      
      public function get mySoulIndex() : int
      {
         return m_mySoulIndex;
      }
      
      public function set selectLvl(param1:int) : void
      {
         m_selectLvl = param1;
         SharedUtilRoot.write("WHEEL_LEVEL_" + GameData.me.id,param1);
      }
      
      public function get selectLvl() : int
      {
         return m_selectLvl;
      }
      
      public function set totalCount(param1:int) : void
      {
         this.m_totalCount = param1;
      }
      
      public function get totalCount() : int
      {
         return this.m_totalCount;
      }
      
      public function resetData() : void
      {
         GameData.me.wheelWinRate = winRate;
         GameData.me.wheelSoulList = getWarSoulList();
         m_roundDetailList = [];
         m_leftSoulIndex = 1;
         m_rightSoulIndex = 1;
         m_mySoulIndex = 1;
         m_warTime = 0;
         m_send = false;
      }
      
      public function setWarTime(param1:int) : void
      {
         m_warTime += 1;
      }
      
      public function checkBornJump() : Boolean
      {
         if(RoomControl.getInstance().checkInWheelRoom())
         {
            return m_leftSoulIndex > 1 || m_rightSoulIndex > 1;
         }
         return false;
      }
      
      public function openPKRacePanel(param1:int = 1) : void
      {
         if(!m_panel)
         {
            m_channel = param1;
            m_panel = new PKRacePanel();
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
         getWheelInfo();
      }
      
      public function set channel(param1:int) : void
      {
         m_channel = param1;
      }
      
      public function get channel() : int
      {
         return m_channel;
      }
      
      public function getWheelInfo() : void
      {
         if(m_channel == 2)
         {
            Send.sendGetWheelBaseInfo();
            Send.sendGetPKModeBanSoulInfo();
         }
         Send.sendGetWheelInfo();
         Send.sendGetWheelBanSoulInfo();
      }
      
      public function getBaseRequest() : void
      {
         Send.sendGetWheelBaseInfo();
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
      }
      
      public function get winRate() : int
      {
         return m_winRate;
      }
      
      public function set dropCount(param1:int) : void
      {
         m_dropCount = param1;
      }
      
      public function get dropCount() : int
      {
         return m_dropCount;
      }
      
      public function set cdTime(param1:int) : void
      {
         m_cdTime = param1;
      }
      
      public function get cdTime() : int
      {
         return m_cdTime;
      }
      
      public function setLeftWarSoulList(param1:Array) : void
      {
         m_leftSoulList = param1;
         initSoulPanel();
         updateWarSoulPanel(m_leftSoulList,m_leftSoulIndex,leftWarSoulPanel);
      }
      
      public function setRightWarSoulList(param1:Array) : void
      {
         m_rightSoulList = param1;
         initSoulPanel();
         updateWarSoulPanel(m_rightSoulList,m_rightSoulIndex,rightWarSoulPanel);
      }
      
      public function setWarSoulIndex(param1:int, param2:int) : void
      {
         m_leftSoulIndex = param1;
         m_rightSoulIndex = param2;
         initSoulPanel();
         updateWarSoulPanel(m_leftSoulList,m_leftSoulIndex,leftWarSoulPanel);
         updateWarSoulPanel(m_rightSoulList,m_rightSoulIndex,rightWarSoulPanel);
      }
      
      public function updateWarSoulPanel(param1:Array, param2:int, param3:PKRaceWarSoulPanel) : void
      {
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         if(param2 > 0 && param1)
         {
            _loc4_ = [];
            _loc6_ = 0;
            _loc5_ = 0;
            while(_loc5_ < param1.length)
            {
               if(_loc5_ != param2 - 1)
               {
                  if(_loc5_ >= param2)
                  {
                     _loc6_ = 1;
                  }
                  _loc4_.push([param1[_loc5_],_loc6_]);
               }
               _loc5_++;
            }
            _loc4_.sort(compare);
            param3.setSoul(_loc4_);
         }
      }
      
      private function compare(param1:Array, param2:Array) : int
      {
         return param2[1] - param1[1];
      }
      
      public function setWheelBox(param1:int) : void
      {
         m_packId = param1;
      }
      
      public function showBoxRewardTip() : void
      {
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc4_:String = null;
         var _loc2_:PackRewardConfigDataItem = null;
         var _loc1_:int = 0;
         if(m_packId > 0)
         {
            _loc4_ = "恭喜你在战场中获得了一个宝箱，开启后获得以下物品：";
            _loc2_ = PackRewardConfigData.getInstance().getItem(m_packId);
            if(_loc2_ && _loc2_.rawList && _loc2_.rawList.length > 0)
            {
               _loc3_ = new PromptMsgCanCallBack(_loc4_,"宝箱奖励",3);
               _loc3_.yesLabel = "确认";
               _loc1_ = 0;
               while(_loc1_ < _loc2_.rawList.length)
               {
                  _loc3_.pustProp(_loc2_.rawList[_loc1_]);
                  _loc1_++;
               }
               PromptWindowControl.getInstance().prompt(_loc3_,false);
            }
         }
         m_packId = 0;
      }
      
      public function updateNormalRewardStatus() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateNormalRewardStatus();
         }
      }
      
      public function checkCheckDrop() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:String = "你今天掉线次数过多，严重影响了他人的游戏体验，请明天再来。";
         if(dropCount >= 5)
         {
            PromptControl.getInstance().autoDestroyText(_loc2_);
            return false;
         }
         if(dropCount >= 3)
         {
            _loc2_ = "你频繁掉线次数较多，影响了他人的游戏体验，请休息";
            _loc1_ = m_cdTime - DateManage.getInstance().getTime().time / 1000;
            if(_loc1_ > 0)
            {
               _loc2_ = _loc2_ + _loc1_ + "秒后再试。";
               PromptControl.getInstance().autoDestroyText(_loc2_);
               return false;
            }
         }
         return true;
      }
      
      public function checkExitSameSoulWar() : Boolean
      {
         var _loc2_:SoulSlotData = null;
         var _loc1_:SoulSlotData = null;
         var _loc4_:SoulSlotXmlData = null;
         var _loc3_:SoulSlotXmlData = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < m_soulTeam.length)
         {
            _loc2_ = SoulModel.getInstance().getSoul(m_soulTeam[_loc5_]);
            _loc4_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc2_.itemId);
            _loc6_ = 0;
            while(_loc6_ < m_soulTeam.length)
            {
               if(_loc6_ != _loc5_)
               {
                  _loc1_ = SoulModel.getInstance().getSoul(m_soulTeam[_loc6_]);
                  if(_loc4_.subType == 0)
                  {
                     if(_loc2_.ball.itemId == _loc1_.ball.itemId)
                     {
                        PromptControl.getInstance().autoDestroyText("出战阵容存在相同的武魂");
                        return true;
                     }
                  }
                  else
                  {
                     _loc3_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc1_.itemId);
                     if(_loc4_.subType == _loc3_.subType)
                     {
                        PromptControl.getInstance().autoDestroyText("出战阵容存在相同的武魂");
                        return true;
                     }
                  }
               }
               _loc6_++;
            }
            _loc5_++;
         }
         return false;
      }
      
      public function checkCanInvite() : Boolean
      {
         var _loc3_:SoulSlotData = null;
         var _loc1_:int = 0;
         var _loc2_:Boolean = true;
         var _loc4_:String = "需要设置3个武魂出战才能开始匹配";
         if(m_soulTeam.length == 3)
         {
            _loc1_ = 0;
            while(_loc1_ < m_soulTeam.length)
            {
               if(m_soulTeam[_loc1_] == 0)
               {
                  _loc2_ = false;
                  break;
               }
               _loc3_ = SoulModel.getInstance().getSoul(m_soulTeam[_loc1_]);
               if(!_loc3_)
               {
                  _loc2_ = false;
                  break;
               }
               _loc1_++;
            }
         }
         else
         {
            _loc2_ = false;
         }
         if(!_loc2_)
         {
            PromptControl.getInstance().autoDestroyText(_loc4_);
         }
         if(!_loc2_)
         {
            PromptControl.getInstance().autoDestroyText(_loc4_);
            return false;
         }
         return !checkExitSameSoulWar();
      }
      
      public function checkPKModeEnter() : Boolean
      {
         var _loc3_:SoulSlotData = null;
         var _loc2_:int = 0;
         var _loc1_:SoulSlotXmlData = null;
         _loc2_ = 0;
         for(; _loc2_ < m_soulTeam.length; _loc2_++)
         {
            if(m_soulTeam[_loc2_] <= 0)
            {
               continue;
            }
            _loc3_ = SoulModel.getInstance().getSoul(m_soulTeam[_loc2_]);
            if(!_loc3_)
            {
               continue;
            }
            _loc1_ = GameData.g_soulKeyBox.getValue(_loc3_.ball.itemId);
            switch(this.curMode - 2)
            {
               case 0:
                  if(_loc3_.ball.beastSlot == 0)
                  {
                     PromptControl.getInstance().autoDestroyTextAtMousePosition("本次比武模式只允许装备天命兽武魂出战");
                     return false;
                  }
                  break;
               case 1:
                  if(_loc1_.soulSex == 0)
                  {
                     PromptControl.getInstance().autoDestroyTextAtMousePosition("本次比武模式只允许男武魂出战");
                     return false;
                  }
                  break;
               case 2:
                  if(_loc1_.soulSex == 1)
                  {
                     PromptControl.getInstance().autoDestroyTextAtMousePosition("本次比武模式只允许女武魂出战");
                     return false;
                  }
            }
         }
         return true;
      }
      
      public function checkCanStartMatch() : Boolean
      {
         var _loc3_:SoulSlotData = null;
         var _loc1_:int = 0;
         var _loc2_:Boolean = true;
         var _loc4_:String = "需要设置3个武魂出战才能开始匹配";
         var _loc5_:int = m_selectLvl;
         if(m_channel == 2)
         {
            _loc5_ = 100;
         }
         while(true)
         {
            if(m_soulTeam.length == 3)
            {
               _loc1_ = 0;
               while(_loc1_ < m_soulTeam.length)
               {
                  if(m_soulTeam[_loc1_] == 0)
                  {
                     _loc2_ = false;
                     break;
                  }
                  _loc3_ = SoulModel.getInstance().getSoul(m_soulTeam[_loc1_]);
                  if(!_loc3_)
                  {
                     _loc2_ = false;
                     break;
                  }
                  if(checkSoulIsBaned(_loc3_.ball.itemId))
                  {
                     PromptControl.getInstance().autoDestroyText("出战阵容中有武魂已被禁用");
                     return false;
                  }
                  if(_loc5_ == 50)
                  {
                     if(_loc3_.ball.soulBallLv > _loc5_)
                     {
                        _loc2_ = false;
                        _loc4_ = "出战阵容所有武魂不能大于" + _loc5_ + "级";
                        break;
                     }
                  }
                  else if(_loc3_.ball.soulBallLv < _loc5_)
                  {
                     _loc2_ = false;
                     _loc4_ = "出战阵容所有武魂需要达到100级";
                     break;
                  }
                  _loc1_++;
               }
               break;
            }
            _loc2_ = false;
            break;
         }
         if(!_loc2_)
         {
            PromptControl.getInstance().autoDestroyText(_loc4_);
         }
         return _loc2_;
      }
      
      public function removeSlotSoul(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_soulTeam.length)
         {
            if(m_soulTeam[_loc2_] == param1)
            {
               m_soulTeam[_loc2_] = 0;
               updatePanelData();
            }
            _loc2_++;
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
      
      public function getWarSoulList() : Array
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
                  if(_loc2_.subType == 0)
                  {
                     if(_loc4_ && _loc4_.itemId == param1.itemId)
                     {
                        return false;
                     }
                  }
                  else if(_loc2_.subType == _loc5_.subType)
                  {
                     return false;
                  }
               }
            }
            _loc3_++;
         }
         return true;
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
      }
      
      public function updatePanelData(param1:Boolean = false) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateData();
            if(param1)
            {
               m_panel.changeSuccess();
            }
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
      
      public function checkPKRacePanelPop() : Boolean
      {
         return m_panel && m_panel.isPopUp;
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
      
      public function updateData() : void
      {
         if(m_panel)
         {
            m_panel.readyToUpdateWhenMainData();
         }
      }
      
      public function createRoomSuccess() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.startMatch();
         }
      }
      
      public function leaveRoomSuccess() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            if(channel == 2 && currStage == 3)
            {
               m_panel.createRoom();
            }
         }
      }
      
      public function matchSuccess() : void
      {
         if(m_panel)
         {
            m_panel.matchSuccess();
         }
      }
      
      public function clearVoteSoulInfo() : void
      {
         m_banSoulList = [];
         m_myVoteList = [];
         m_voteSoulList = [];
      }
      
      public function updateVoteSoulList(param1:int, param2:int) : void
      {
         m_voteSoulList.push([param1,param2.toString()]);
      }
      
      public function updateMyVoteList(param1:int) : void
      {
         m_myVoteList.push(param1);
      }
      
      public function updateBanSoulList(param1:int, param2:int) : void
      {
         m_banSoulList.push([param1,param2]);
      }
      
      public function sortBanSoulList() : void
      {
         m_banSoulList.sort(compareBanSoul);
      }
      
      private function compareBanSoul(param1:Array, param2:Array) : int
      {
         if(param1[1] == param2[1])
         {
            return param1[0] - param2[0];
         }
         return param2[1] - param1[1];
      }
      
      public function updateBanSoulData() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.refreshBanSoulData();
            m_panel.updateData();
         }
      }
      
      public function checkSoulIsBaned(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Array = m_banSoulList;
         if(this.channel == 2)
         {
            _loc2_ = this.pkBanSoulList;
         }
         if(_loc2_ && _loc2_.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               if(param1 == _loc2_[_loc3_][0])
               {
                  return true;
               }
               _loc3_++;
            }
         }
         return false;
      }
      
      public function getBanSoulInfo() : void
      {
         if(this.channel == 2)
         {
            this.pkSelectVoteList = [];
            Send.sendGetPKModeBanSoulInfo();
         }
         else
         {
            clearSelectVoteList();
            Send.sendGetWheelBanSoulInfo();
         }
      }
      
      public function get banSoulList() : Array
      {
         return m_banSoulList;
      }
      
      public function get voteSoulList() : Array
      {
         return m_voteSoulList;
      }
      
      public function checkVoted() : Boolean
      {
         if(this.channel == 2)
         {
            return this.pkMyVoteList.length > 0;
         }
         return m_myVoteList.length > 0;
      }
      
      public function checkSoulVoted(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Array = m_myVoteList;
         if(this.channel == 2)
         {
            _loc2_ = this.pkMyVoteList;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_] == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function get selectVoteList() : Array
      {
         return m_selectVoteList;
      }
      
      public function clearSelectVoteList() : void
      {
         m_selectVoteList = [];
      }
      
      public function updateSelectSoulVote(param1:*, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = m_selectVoteList;
         if(this.channel == 2)
         {
            _loc3_ = this.pkSelectVoteList;
         }
         if(param2)
         {
            _loc3_.push(param1);
         }
         else if(_loc3_.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               if(_loc3_[_loc4_] == param1)
               {
                  _loc3_.splice(_loc4_,1);
                  break;
               }
               _loc4_++;
            }
         }
      }
      
      public function clearPKModeVoteSoulInfo() : void
      {
         pkBanSoulList = [];
         pkMyVoteList = [];
         pkVoteSoulList = [];
      }
      
      public function openPKRaceRankPanel(param1:int) : void
      {
         if(!m_rankPanel)
         {
            m_rankPanel = new PKRaceRankPanel(param1);
         }
         if(m_rankPanel && !m_rankPanel.isPopUp)
         {
            m_rankPanel.rankType = param1;
            m_rankPanel.show();
         }
      }
      
      public function updateRankData() : void
      {
         if(m_rankPanel && m_rankPanel.isPopUp)
         {
            m_rankPanel.updateRankData();
         }
      }
      
      public function updateGroupRankData() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateGroupRankData();
         }
      }
      
      public function updateRaceData() : void
      {
         if(m_panel && m_panel.isPopUp && m_channel == 2)
         {
            switch(currStage - 3)
            {
               case 0:
                  m_panel.updateGroupData();
                  break;
               case 1:
                  m_panel.updateEliminateData();
                  break;
               case 2:
                  m_panel.updateFinalData();
            }
         }
      }
      
      public function checkEnterGroup() : Boolean
      {
         return groupMatchList && groupMatchList.length > 0;
      }
      
      public function checkEnterEliminate() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(eliminateList && eliminateList.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < eliminateList.length)
            {
               _loc1_ = eliminateList[_loc2_];
               _loc3_ = 0;
               while(_loc3_ < _loc1_.length)
               {
                  if(_loc1_[_loc3_][0] == GameData.me.id)
                  {
                     _loc4_ = int(_loc1_[_loc3_][2]);
                  }
                  _loc3_++;
               }
               _loc2_++;
            }
         }
         if(_loc4_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("你没有进入32强赛阶段，下一轮要加油哦");
            return false;
         }
         return checkTime(_loc4_);
      }
      
      private function checkTime(param1:int) : Boolean
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         if(param1 > _loc2_)
         {
            PromptControl.getInstance().autoDestroyText("比赛还未开始");
            return false;
         }
         if(_loc2_ > param1 + 100)
         {
            PromptControl.getInstance().autoDestroyText("匹配比赛时间已经结束");
            return false;
         }
         return true;
      }
      
      public function checkEnterFinal() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         if(finalList && finalList.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < finalList.length)
            {
               _loc1_ = finalList[_loc2_];
               if(_loc1_[0] == GameData.me.id)
               {
                  _loc3_ = int(_loc1_[2]);
               }
               _loc2_++;
            }
         }
         if(_loc3_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("你没有进入冠军争夺赛阶段，下一轮要加油哦");
            return false;
         }
         return checkTime(_loc3_);
      }
      
      public function getWarSoulName() : String
      {
         var _loc2_:SoulSlotData = null;
         var _loc3_:int = 0;
         var _loc5_:String = "";
         var _loc1_:Array = getWarSoulList();
         var _loc4_:int = int(_loc1_.length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            if(_loc1_[_loc3_] > 0)
            {
               _loc2_ = SoulModel.getInstance().getSoul(m_soulTeam[_loc3_]);
               if(_loc2_ && _loc2_.ball.soulRebirth > 0)
               {
                  _loc5_ = _loc5_ + "转·" + GameData.g_propList.getProp(_loc1_[_loc3_]).name;
               }
               else
               {
                  _loc5_ += GameData.g_propList.getProp(_loc1_[_loc3_]).name;
               }
               if(_loc3_ != _loc4_ - 1)
               {
                  _loc5_ += ",";
               }
            }
            _loc3_++;
         }
         return _loc5_;
      }
      
      public function saveRoundDetail(param1:Boolean) : void
      {
         var _loc3_:String = null;
         var _loc4_:SoulSlotData = null;
         var _loc2_:Array = getWarSoulList();
         var _loc5_:String = "";
         if(_loc2_[mySoulIndex - 1] && _loc2_[mySoulIndex - 1] > 0)
         {
            _loc3_ = GameData.g_propList.getProp(_loc2_[mySoulIndex - 1]).name;
            _loc4_ = SoulModel.getInstance().getSoul(m_soulTeam[mySoulIndex - 1]);
            if(_loc4_ && _loc4_.ball.soulRebirth > 0)
            {
               _loc3_ = "转·" + _loc3_;
            }
            if(param1)
            {
               _loc5_ = _loc3_ + "," + "胜";
            }
            else
            {
               _loc5_ = _loc3_ + "," + "负";
            }
         }
         m_roundDetailList.push(new Array(_loc5_));
      }
      
      public function sendJSON(param1:int = 1) : void
      {
         if(m_send)
         {
            return;
         }
         m_send = true;
         var _loc3_:int = m_leftSoulIndex + m_rightSoulIndex - 1;
         if(_loc3_ < 0)
         {
            _loc3_ = 0;
         }
         var _loc4_:String = "负";
         if(param1 == 0)
         {
            _loc4_ = "胜";
         }
         var _loc2_:Array = new Array({
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "server":CommonUtils.getServerDesc(),
            "soulName":getWarSoulName(),
            "round":_loc3_.toString(),
            "time":m_warTime.toString() + "秒",
            "winRate":m_winRate / 100 + "%",
            "fightType":RoomControl.getInstance().stateData.roomType,
            "fightid":ServerList.gameserToken,
            "date":DateManage.getInstance().getReportTime().time,
            "result":_loc4_,
            "roomId":CompeteModule.getInstance().getFightId().toString(),
            "detail":getRoundDetail()
         });
         ReportLogUtils.send(_loc2_,"wheel");
      }
      
      public function getRoundDetail() : String
      {
         var _loc1_:int = 0;
         var _loc2_:String = "{";
         _loc1_ = 0;
         while(_loc1_ < m_roundDetailList.length)
         {
            _loc2_ += "{" + m_roundDetailList[_loc1_] + "}";
            if(_loc1_ != m_roundDetailList.length - 1)
            {
               _loc2_ += ",";
            }
            _loc1_++;
         }
         return _loc2_ + "}";
      }
      
      public function openRecordRank() : void
      {
         if(!m_recordRank)
         {
            m_recordRank = new PKRaceRecordRankPanel();
         }
         if(!m_recordRank.isPopUp)
         {
            m_recordRank.show();
         }
         Send.sendRecordRankList();
      }
      
      public function refreshRecordRank(param1:Array) : void
      {
         if(m_recordRank && m_recordRank.isPopUp)
         {
            m_recordRank.refresh(param1);
         }
      }
   }
}

