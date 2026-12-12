package control.room
{
   public class PKInviteControl
   {
      
      private static var g_instance:PKInviteControl;
      
      private var m_isAudienceOpen:Boolean = true;
      
      public function PKInviteControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : PKInviteControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new PKInviteControl();
         return g_instance;
      }
      
      public function get isAudienceOpen() : Boolean
      {
         return m_isAudienceOpen;
      }
      
      public function openHall() : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            RoomControl.getInstance().requestLeaveRoom();
         }
         RoomControl.getInstance().setRoomType(18);
         RoomControl.getInstance().openHallPanel(10,true);
      }
   }
}

