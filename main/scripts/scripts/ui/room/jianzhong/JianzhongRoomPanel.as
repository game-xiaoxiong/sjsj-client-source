package ui.room.jianzhong
{
   import cfg.Global;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import ui.room.RoomData;
   
   public class JianzhongRoomPanel extends RoomPanelWithLimitTime
   {
      
      public function JianzhongRoomPanel(param1:MovieClip)
      {
         super(param1,3);
      }
      
      override public function abs_checkIfShow(param1:RoomStateData) : Boolean
      {
         if(param1.panelType == 13)
         {
            return true;
         }
         return false;
      }
      
      override public function abs_resetRoomData(param1:RoomData) : void
      {
         super.abs_resetRoomData(param1);
         this.m_textRoomId.text = param1.name;
         this.m_textMode.text = "剑冢";
         this.m_textPassName.text = "剑冢（zhǒng）(" + RoomControl.getInstance().getAdventureTimesDes(param1.type,true) + ")";
         Global.g_LocalEvents.addEventListener("UPDATE_ASSIST_FIGHT_CHANGE",onAssistFightChange);
      }
      
      private function onAssistFightChange(param1:LocalEvent) : void
      {
         var _loc2_:RoomData = RoomControl.getInstance().stateData.roomData;
         if(_loc2_ && _loc2_.type > 0)
         {
            this.m_textPassName.text = "剑冢（zhǒng）(" + RoomControl.getInstance().getAdventureTimesDes(_loc2_.type,true) + ")";
         }
      }
   }
}

