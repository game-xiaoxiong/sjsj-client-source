package newFunc.teamHall
{
   import cfg.Global;
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class TeamHallMainPanel extends F_window
   {
      
      private var m_vecChannelBtn:Vector.<F_button>;
      
      private var m_channel:int = 0;
      
      private var m_waitClose:Boolean = false;
      
      private var m_findPanel:TeamHallFindPanel;
      
      private var m_myTeamPanel:TeamHallMyTeamPanel;
      
      private var m_btnFast:SimpleButton;
      
      private var m_btnCreate:SimpleButton;
      
      private var m_list:Array;
      
      public function TeamHallMainPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         moveable = false;
         this.closeByEsc = false;
         this.layer = 8;
         m_resourceList = ["TeamHall"];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("TeamHall_Main_MC") as MovieClip;
         m_mainView.x = 172;
         m_mainView.y = 23;
         m_vecChannelBtn = new Vector.<F_button>();
         _loc1_ = 1;
         while(_loc1_ < 3)
         {
            m_vecChannelBtn.push(new F_button(m_mainView["fla_btnChannel" + _loc1_]));
            m_vecChannelBtn[_loc1_ - 1].index = _loc1_ - 1;
            m_vecChannelBtn[_loc1_ - 1].addEventListener("click",OnBtnChannelClicked);
            _loc1_++;
         }
         m_btnFast = m_mainView["fla_btnFast"] as SimpleButton;
         m_btnCreate = m_mainView["fla_btnCreate"] as SimpleButton;
         m_btnFast.addEventListener("click",onFastClick);
         m_btnCreate.addEventListener("click",onCreateClick);
         m_findPanel = new TeamHallFindPanel(m_mainView["fla_mcFindTeam"]);
         m_myTeamPanel = new TeamHallMyTeamPanel(m_mainView["fla_mcMyTeam"]);
         m_myTeamPanel.visible = false;
         switchChannel(this.m_channel);
         super.createChildren();
      }
      
      public function get channel() : int
      {
         return this.m_channel;
      }
      
      public function initChannel() : int
      {
         if(RoomControl.getInstance().isInRoom)
         {
            this.m_channel = 1;
         }
         else
         {
            this.m_channel = 0;
         }
         return undefined;
      }
      
      private function onFastClick(param1:MouseEvent) : void
      {
         if(!checkInRoom())
         {
            if(!this.m_list || this.m_list.length == 0)
            {
               openOrCreateRoom();
            }
            else
            {
               TeamHallControl.getInstance().requestEnterRoom(this.m_list[0],true);
            }
         }
      }
      
      private function onCreateClick(param1:MouseEvent) : void
      {
         if(!checkInRoom())
         {
            openOrCreateRoom();
         }
      }
      
      private function checkInRoom() : Boolean
      {
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("当前还在队伍房间中");
            return true;
         }
         return false;
      }
      
      private function openOrCreateRoom() : void
      {
         var _loc1_:int = 0;
         if(this.m_channel == 0)
         {
            _loc1_ = TeamHallControl.getInstance().cacheSelectPassId;
         }
         else
         {
            _loc1_ = TeamHallControl.getInstance().selectedPassId;
         }
         if(_loc1_ == 0)
         {
            TeamHallControl.getInstance().openSelectPass(2);
         }
         else
         {
            TeamHallControl.getInstance().requestCreateRoom();
         }
      }
      
      private function OnBtnChannelClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_channel != _loc2_.index)
         {
            switchChannel(_loc2_.index);
         }
      }
      
      public function switchChannel(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecChannelBtn)
         {
            _loc2_.selected = false;
         }
         this.m_channel = param1;
         this.refreshView();
         m_vecChannelBtn[this.m_channel].selected = true;
      }
      
      public function refreshView() : void
      {
         if(this.m_mainView)
         {
            this.m_findPanel.visible = this.m_channel == 0;
            this.m_myTeamPanel.visible = this.m_channel == 1;
            switch(this.m_channel)
            {
               case 0:
                  TeamHallControl.getInstance().requestTeamList();
                  break;
               case 1:
                  this.m_myTeamPanel.update();
            }
            this.resetBtnState();
         }
      }
      
      private function resetBtnState() : void
      {
         this.m_btnCreate.visible = this.m_channel == 0 || this.m_channel == 1 && !RoomControl.getInstance().isInRoom;
         this.m_btnFast.visible = this.m_channel == 0 || this.m_channel == 1 && !RoomControl.getInstance().isInRoom;
      }
      
      public function updateTeamList(param1:Array) : void
      {
         m_list = param1;
         this.m_findPanel.update(param1);
      }
      
      public function updateRoomData() : void
      {
         var _loc1_:Boolean = RoomControl.getInstance().isInRoom;
         if(!_loc1_ && m_waitClose)
         {
            this.closePanel();
         }
         else if(this.m_channel == 0)
         {
            this.switchChannel(1);
         }
         else
         {
            this.m_myTeamPanel.update();
         }
         this.resetBtnState();
      }
      
      public function refreshCountDown(param1:int) : void
      {
         this.m_myTeamPanel.refreshCountDown(param1);
      }
      
      override public function hide() : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            m_waitClose = true;
            TeamHallControl.getInstance().exitRoom();
         }
         else
         {
            closePanel();
         }
      }
      
      private function closePanel() : void
      {
         this.m_channel = 0;
         TeamHallControl.getInstance().selectedPassId = 0;
         TeamHallControl.getInstance().isMatch = 0;
         super.hide();
      }
      
      override public function show() : void
      {
         super.show();
         m_waitClose = false;
         if(this.m_mainView)
         {
            switchChannel(this.m_channel);
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
      }
   }
}

