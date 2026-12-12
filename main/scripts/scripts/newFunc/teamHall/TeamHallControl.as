package newFunc.teamHall
{
   import animation.ITween;
   import control.TweenControl;
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureGroup;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import data.propData.PropBaseData;
   import func.mission.MissionModule;
   import ui.PopUpControl;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   
   public class TeamHallControl implements ITween
   {
      
      private static var m_instance:TeamHallControl;
      
      public static var ASSIST_FIGHT_DESC:String = "1、副本奖励次数不足时，允许以助战方式进入副本，此时通关后没有副本奖励\n\n 2、以助战方式通关副本时，若队伍内有玩家存在副本奖励次数，则助战者可获得助战奖励：猫币*10\n\n 3、每天最多获得5次助战奖励";
      
      public static var TEAM_TYPE_NAME:Array = ["所有","天命兽","远航","试炼塔","活动","战魂殿","其他"];
      
      public static var hunterPassList:Array = [];
      
      public var selectPassList:Array = [];
      
      public var selectedPassId:int = 0;
      
      public var cacheSelectPassId:int = 0;
      
      public var clickPassId:int = 0;
      
      public var teamType:int = 0;
      
      public var isMatch:int = 0;
      
      public var curTeamList:Array = [];
      
      private var m_teamHall:TeamHallMainPanel;
      
      private var m_selectPass:SelectPassPanel;
      
      public function TeamHallControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : TeamHallControl
      {
         if(!m_instance)
         {
            addHunterPass();
            m_instance = new TeamHallControl();
         }
         return m_instance;
      }
      
      public static function addHunterPass() : void
      {
         var _loc2_:HunterData = null;
         var _loc5_:PropBaseData = null;
         var _loc3_:AdventureData = null;
         var _loc4_:int = 0;
         var _loc1_:Array = [10401,10182,10022];
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc2_ = HunterDataModel.getInstance().getHunterDataBySoulId(_loc1_[_loc4_]);
            _loc5_ = GameData.g_propList.getProp(_loc1_[_loc4_]);
            if(_loc2_)
            {
               _loc3_ = new AdventureData();
               _loc3_.initStaticData(_loc2_.passID,_loc5_.name,5,_loc2_.level);
               AdventureModel.getInstance().getTeamListByType(0).push(_loc3_);
               AdventureModel.getInstance().getTeamListByType(_loc3_.teamType).push(_loc3_);
               hunterPassList[_loc3_.id] = _loc3_;
            }
            _loc4_++;
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function openTeamHall(param1:int = 0) : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("房间状态下不能打开组队界面");
            return;
         }
         cacheSelectPassId = param1;
         if(!m_teamHall)
         {
            m_teamHall = new TeamHallMainPanel();
         }
         m_teamHall.initChannel();
         if(!this.m_teamHall.isPopUp)
         {
            this.m_teamHall.show();
         }
         MissionModule.getInstance().hideMissionListPanel();
         AdventureMapContorl.getInstance().closePanel();
         if(RoomControl.getInstance().passRoomPanel)
         {
            if(RoomControl.getInstance().passRoomPanel.isPopUp)
            {
               RoomControl.getInstance().passRoomPanel.hide();
            }
         }
      }
      
      public function checkInTeamHallPanel() : Boolean
      {
         if(this.m_teamHall && this.m_teamHall.isPopUp)
         {
            return true;
         }
         return false;
      }
      
      public function getChannel() : int
      {
         return this.m_teamHall.channel;
      }
      
      public function showTeamHall(param1:Boolean) : void
      {
         if(this.checkInTeamHallPanel())
         {
            this.m_teamHall.visible = param1;
            if(param1)
            {
               PopUpControl.showMask();
            }
            else
            {
               PopUpControl.hideMask();
            }
         }
      }
      
      public function requestTeamList() : void
      {
         if(this.cacheSelectPassId > 0)
         {
            TeamHallSend.requestTeamListByPassId(this.teamType,this.cacheSelectPassId);
         }
         else
         {
            TeamHallSend.requestTeamList(this.teamType);
         }
      }
      
      public function updateTeamList(param1:Array) : void
      {
         if(this.m_teamHall && this.m_teamHall.isPopUp)
         {
            curTeamList = param1;
            this.m_teamHall.updateTeamList(param1);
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
      
      public function requestCreateRoom() : void
      {
         if(this.m_teamHall.channel == 0)
         {
            RoomControl.getInstance().stateData.roomType = this.cacheSelectPassId;
            this.selectedPassId = this.cacheSelectPassId;
         }
         else
         {
            RoomControl.getInstance().stateData.roomType = this.selectedPassId;
         }
         if(!RoomControl.getInstance().checkCanEnter(RoomControl.getInstance().stateData.roomType))
         {
            return;
         }
         RoomControl.getInstance().onCreatRoom(RoomControl.getInstance().stateData.roomType);
      }
      
      public function requestEnterRoom(param1:TeamRoomData, param2:Boolean = false) : void
      {
         if(!RoomControl.getInstance().checkLevelEnough(param1.passId))
         {
            return;
         }
         if(!RoomControl.getInstance().checkCanEnter(param1.passId))
         {
            return;
         }
         trace("点击房间的事件roomId[",param1.serialNumber,"]");
         if(param1)
         {
            if(param2)
            {
               TeamHallSend.requestQuickMatch(param1.passId);
            }
            else if(param1.hasPassword)
            {
               RoomControl.getInstance().openPassWordPanel(param1.serialNumber);
            }
            else
            {
               RoomControl.getInstance().requestEnterRoom(param1.serialNumber,"");
            }
         }
      }
      
      public function updateRoomData() : void
      {
         if(this.m_teamHall && this.m_teamHall.isPopUp)
         {
            this.m_teamHall.updateRoomData();
         }
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_teamHall && this.m_teamHall.isPopUp)
         {
            if(this.isMatch == 1)
            {
               this.m_teamHall.refreshCountDown(param1);
            }
         }
      }
      
      public function openSelectPass(param1:int = 1, param2:int = 0) : void
      {
         if(!m_selectPass)
         {
            m_selectPass = new SelectPassPanel();
         }
         m_selectPass.action = param1;
         this.clickPassId = 0;
         if(!this.m_selectPass.isPopUp)
         {
            this.m_selectPass.show();
         }
      }
      
      public function closeSelectPass() : void
      {
         if(this.m_selectPass && this.m_selectPass.isPopUp)
         {
            this.m_selectPass.hide();
         }
      }
      
      public function chenckPassOpen(param1:*) : Boolean
      {
         var _loc3_:AdventureGroup = null;
         var _loc2_:AdventureData = AdventureModel.getInstance().getDataById(param1);
         if(_loc2_)
         {
            _loc3_ = AdventureModel.getInstance().getGroupById(_loc2_.groupId);
            if(!_loc3_ || !_loc3_.enabled)
            {
               PromptControl.getInstance().autoDestroyText("副本未开启");
               return false;
            }
         }
         return true;
      }
   }
}

