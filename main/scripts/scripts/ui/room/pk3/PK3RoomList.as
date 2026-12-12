package ui.room.pk3
{
   import cfg.Global;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.room.RoomList;
   import uiComponent.window.F_window;
   
   public class PK3RoomList extends F_window
   {
      
      private var m_roomList:RoomList;
      
      private var m_channelControler:PK3ChannelControler;
      
      public function PK3RoomList()
      {
         super();
         this.isExclusive = true;
         this.exclusiveType = 2;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         this.moveable = false;
         this.layer = 7;
         this.addResourceArr(["PK2RoomList","PK3Loading","CompeteAnimation"]);
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("PK3_RoomListPanel_Mc") as MovieClip;
         m_roomList = new RoomList(m_mainView,0);
         m_channelControler = new PK3ChannelControler(m_mainView);
         super.createChildren();
         this.resetData();
      }
      
      public function resetData() : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         m_roomList.update();
         m_channelControler.update();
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
         if(param1.panelType == 9)
         {
            return true;
         }
         return false;
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         RoomControl.getInstance().closePanel();
      }
   }
}

