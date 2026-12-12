package func.desperatePass
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.data.DataBackpackControl;
   import control.room.RoomControl;
   import control.skill.HitTestCampManage;
   import func.specialReward.SpecialRewardControl;
   import ui.adventure.AdventureMapContorl;
   import utils.StringUtil;
   
   public class DesperatePassControl implements ITween
   {
      
      private static var m_instance:DesperatePassControl;
      
      public var statusEndTime:int;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      private var m_panel:DesperatePassPanel;
      
      public var m_cardList:Array = [];
      
      public var m_mySkillList:Array = [];
      
      public var m_myBuffList:Array = [];
      
      public var m_leftSelectTime:int;
      
      public var m_selectedPeopleNum:int;
      
      private var m_lvPanel:SkillLvSelectPanel;
      
      public var m_selectSkillIndex:int;
      
      public var m_resultList:Array;
      
      public var m_resultPlayerInfo:Array;
      
      private var m_endPanel:PassEndPanel;
      
      public var m_currentSelectSoulId:int;
      
      public var m_currentMatchState:int;
      
      public var m_soulList:Array = [];
      
      public var m_myRankScore:int;
      
      public var m_myKillCount:int;
      
      public var m_chanllengeCount:int;
      
      public var m_teamList:Array = [];
      
      public var m_rankList:Array = [];
      
      public var m_materialCount:int;
      
      public var m_exchangeList:Array = [];
      
      public var m_passInfoList:Array = [];
      
      public var m_desperateLv:int;
      
      public var m_desperateExp:int;
      
      public var m_myBuff:Array = [];
      
      public var m_deltaTime:int = 0;
      
      public var frame:int = 200;
      
      private var g_soulArr:Array;
      
      public function DesperatePassControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
      }
      
      public static function getInstance() : DesperatePassControl
      {
         if(!m_instance)
         {
            m_instance = new DesperatePassControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new DesperatePassPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         DesperatePassSend.requestAllData();
         AdventureMapContorl.getInstance().closePanel();
         if(RoomControl.getInstance().passRoomPanel)
         {
            if(RoomControl.getInstance().passRoomPanel.isPopUp)
            {
               RoomControl.getInstance().passRoomPanel.hide();
            }
         }
         if(m_endPanel && m_endPanel.isPopUp)
         {
            m_endPanel.hide();
            m_endPanel.destroy();
            m_endPanel = null;
            openPassEndPanel();
         }
      }
      
      public function checkInDesperatePassPanel() : Boolean
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            return true;
         }
         return false;
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
         var _loc1_:int = 2 - this.m_chanllengeCount;
         SpecialRewardControl.getInstance().updateCount(131,_loc1_);
      }
      
      public function closePanel() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function openSkillLvSelectPanel() : void
      {
         if(!m_lvPanel)
         {
            m_lvPanel = new SkillLvSelectPanel();
         }
         if(!m_lvPanel.isPopUp)
         {
            m_lvPanel.layer = 7;
            m_lvPanel.show();
            m_selectSkillIndex = 0;
         }
         m_lvPanel.update();
      }
      
      public function closeSkillLvSelectPanel() : void
      {
         if(m_lvPanel)
         {
            m_lvPanel.hide();
            m_lvPanel.destroy();
            m_lvPanel = null;
         }
      }
      
      public function checkSkillLvSelectStatus() : Boolean
      {
         return this.m_lvPanel && this.m_lvPanel.isPopUp;
      }
      
      public function setSkillIndex(param1:*) : void
      {
         m_selectSkillIndex = param1;
         if(m_lvPanel)
         {
            m_lvPanel.update();
         }
      }
      
      public function selectSkillLvByKeyCode(param1:int) : void
      {
         this.m_lvPanel.selectSkillLvByKeyCode(param1);
      }
      
      public function openPassEndPanel() : void
      {
         if(!m_endPanel)
         {
            m_endPanel = new PassEndPanel();
         }
         if(!m_endPanel.isPopUp)
         {
            m_endPanel.show();
            m_endPanel.update();
         }
      }
      
      public function exitRoom() : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            RoomControl.getInstance().requestLeaveRoom();
         }
         RoomControl.getInstance().stateData.isRoomOpen = false;
      }
      
      public function setSelectSoulId(param1:int) : void
      {
         m_currentSelectSoulId = param1;
         this.update();
      }
      
      public function setMatchState(param1:int) : void
      {
         m_currentMatchState = param1;
         this.update();
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Boolean = true;
         m_deltaTime += param1;
         frameCount = frameCount + 1;
         if(!HitTestCampManage.getCompanionMap(1))
         {
            return;
         }
         frameTime += 33;
         if(this.m_lvPanel && this.m_lvPanel.isPopUp)
         {
            if(m_leftSelectTime > 0)
            {
               m_leftSelectTime -= param1;
               _loc2_ = m_leftSelectTime / 10000 * frame;
               _loc2_ = _loc2_ > frame ? frame : _loc2_;
               this.m_lvPanel.updateProgress(frame - _loc2_);
            }
            else
            {
               this.m_lvPanel.updateProgress(frame);
            }
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDesperatePass");
         g_soulArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_soulArr.push(_loc2_);
            }
         }
      }
      
      public function getSoulDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_soulArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_soulArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function ifCanEnterRoom() : Boolean
      {
         var _loc4_:int = 0;
         var _loc1_:Object = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            _loc1_ = this.getSoulDataById(_loc4_ + 1);
            _loc5_ = int(_loc1_["SoulId"]);
            _loc3_ = DataBackpackControl.getInstance().getHaveSoulNum(_loc5_,3,100);
            if(_loc3_ > 0)
            {
               _loc2_ += 1;
            }
            _loc4_++;
         }
         return _loc2_ >= 3;
      }
      
      public function getCurrentExpPercentByLv(param1:int, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:Object = this.getSoulDataById(7);
         var _loc5_:Array = StringUtil.extractStringToNumberArray(_loc3_["Exp"]);
         return int(param2 / _loc5_[param1] * 100);
      }
   }
}

