package data.friendData
{
   import data.DataChatMsg;
   
   public class ReceiveChatMsgData
   {
      
      private var m_inviteType:int;
      
      private var m_roleID:int;
      
      private var m_roleRID:int;
      
      private var m_roleLevel:int;
      
      private var m_roleCareID:int;
      
      private var m_roleName:String;
      
      private var m_message:DataChatMsg;
      
      public var m_sortTime:int;
      
      public var roleSex:int;
      
      public function ReceiveChatMsgData()
      {
         super();
      }
      
      public function get inviteType() : int
      {
         return this.m_inviteType;
      }
      
      public function set inviteType(param1:int) : void
      {
         this.m_inviteType = param1;
      }
      
      public function get roleID() : int
      {
         return this.m_roleID;
      }
      
      public function set roleID(param1:int) : void
      {
         this.m_roleID = param1;
      }
      
      public function get roleRID() : int
      {
         return this.m_roleRID;
      }
      
      public function set roleRID(param1:int) : void
      {
         this.m_roleRID = param1;
      }
      
      public function get roleLevel() : int
      {
         return this.m_roleLevel;
      }
      
      public function set roleLevel(param1:int) : void
      {
         this.m_roleLevel = param1;
      }
      
      public function get roleCareID() : int
      {
         return this.m_roleCareID;
      }
      
      public function set roleCareID(param1:int) : void
      {
         this.m_roleCareID = param1;
      }
      
      public function get roleName() : String
      {
         return this.m_roleName;
      }
      
      public function set roleName(param1:String) : void
      {
         this.m_roleName = param1;
      }
      
      public function get message() : DataChatMsg
      {
         return this.m_message;
      }
      
      public function set message(param1:DataChatMsg) : void
      {
         this.m_message = param1;
      }
   }
}

