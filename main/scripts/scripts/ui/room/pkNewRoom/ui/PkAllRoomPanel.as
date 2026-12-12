package ui.room.pkNewRoom.ui
{
   import control.compete.CompeteChannelData;
   import control.compete.CompeteChannelDataControl;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import ui.room.CompeteRoomPanel;
   
   public class PkAllRoomPanel extends CompeteRoomPanel
   {
      
      private var m_hasShowSoulLevelNotMatch:Boolean;
      
      public function PkAllRoomPanel(param1:MovieClip)
      {
         super(param1);
         m_roomName = "应该在别的地方说明这是神马房间";
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         return false;
      }
      
      override public function hide() : void
      {
         m_hasShowSoulLevelNotMatch = false;
         super.hide();
      }
      
      override protected function setAdvertisementVisible(param1:Boolean) : void
      {
         m_mcAdvVec[1].visible = param1;
      }
      
      override protected function resetState() : void
      {
         super.resetState();
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         if(!CompeteChannelDataControl.getInstance().curSoulCanEnter(_loc1_))
         {
            if(!this.isMatching)
            {
               if(!m_hasShowSoulLevelNotMatch)
               {
                  this.showSoulLevelMsg();
                  m_hasShowSoulLevelNotMatch = true;
               }
            }
         }
      }
      
      private function showSoulLevelMsg() : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         var _loc1_:CompeteChannelData = CompeteChannelDataControl.getInstance().getChannelData(_loc2_);
         PromptControl.getInstance().autoDestroyText(_loc1_.getSoulLevelDesc());
      }
      
      override public function onStartGame(param1:MouseEvent) : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         if(RoomControl.getInstance().stateData.playerCount == 2)
         {
            RoomControl.getInstance().requestStartPK();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("世间最痛苦的事莫过于难逢敌手，你还差一个对手");
         }
      }
      
      override public function onGetReady(param1:MouseEvent) : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         if(!CompeteChannelDataControl.getInstance().curSoulCanEnter(_loc2_))
         {
            showSoulLevelMsg();
         }
         else
         {
            super.onGetReady(param1);
         }
      }
   }
}

