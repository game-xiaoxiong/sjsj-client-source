package ui.room.PK2
{
   import cfg.Global;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.room.RoomList;
   import uiComponent.button.F_buttonWithTip;
   import uiComponent.window.F_window;
   
   public class PK2RoomList extends F_window
   {
      
      private var m_roomList:RoomList;
      
      private var m_channelControler:PK2ChannelControler;
      
      private var m_btnGO:F_buttonWithTip;
      
      public function PK2RoomList()
      {
         super();
         this.isExclusive = true;
         exclusiveType = 2;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         this.layer = 7;
         this.addResourceArr(["PK2RoomList","PK2Loading"]);
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("PK2_RoomListPanel_Mc") as MovieClip;
         m_roomList = new RoomList(m_mainView,0);
         m_channelControler = new PK2ChannelControler(m_mainView);
         m_btnGO = new F_buttonWithTip(m_mainView["fla_btn1V1"]);
         m_btnGO.tipContent = "前往1V1PK";
         m_btnGO.addEventListener("click",onGO1V1);
         super.createChildren();
         this.resetData();
      }
      
      public function update() : void
      {
         var _loc1_:RoomStateData = RoomControl.getInstance().stateData;
         if(_loc1_.isHideAll || _loc1_.isInBattle || !_loc1_.isRoomOpen)
         {
            if(this.isPopUp)
            {
               this.hide();
            }
         }
         else if(_loc1_.nowIsInRoom)
         {
            if(this.isPopUp)
            {
               this.hide();
            }
         }
         else if(this.checkIfShow(_loc1_))
         {
            if(!this.isPopUp)
            {
               this.show();
            }
            this.resetData();
         }
         else if(this.isPopUp)
         {
            this.hide();
         }
      }
      
      private function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(param1.panelType == 8)
         {
            return true;
         }
         return false;
      }
      
      public function resetData() : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         m_roomList.update();
         this.m_channelControler.update();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         RoomControl.getInstance().closePanel();
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      private function onGO1V1(param1:MouseEvent) : void
      {
         this.closeBtn_clickHandler(param1);
         RoomControl.getInstance().open1V1Room();
      }
   }
}

