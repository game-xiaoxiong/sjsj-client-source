package event
{
   import flash.events.Event;
   
   public class FriendListEvent extends Event
   {
      
      public static const FRIEND_LIST_ADD:String = "friend_list_add";
      
      public static const FRIEND_LIST_UPDATE:String = "friend_list_update";
      
      public static const ENEMY_LIST_UPDATE:String = "enemy_list_update";
      
      public static const BLACK_LIST_UPDATE:String = "black_list_update";
      
      public static const RECENT_LIST_UPDATE:String = "recent_list_update";
      
      public static const FRIEND_LIST_DELETE:String = "friend_delete";
      
      public static const FRIEND_ONLINE_UPDATE:String = "friend_online_update";
      
      public static const REC_LIST_UPDATE:String = "rec_list_update";
      
      public static const NEW_LIST_UPDATE:String = "new_list_update";
      
      public var name:String;
      
      public function FriendListEvent(param1:String, param2:String = "", param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.name = param2;
      }
   }
}

