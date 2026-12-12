package ui.social
{
   import control.prompt.message.AbsPromptMessage;
   import net.protocol.chat.Send;
   
   public final class GotAddFriendReqMsgBoxImp extends AbsPromptMessage
   {
      
      private var m_fromPlayerId:uint;
      
      private var m_fromPlayerName:String;
      
      public function GotAddFriendReqMsgBoxImp()
      {
         super();
         this.m_fromPlayerId = 0;
         this.m_fromPlayerName = "";
         this.m_type = 4;
      }
      
      public function set fromPlayerId(param1:uint) : void
      {
         m_fromPlayerId = param1;
      }
      
      public function set fromPlayerName(param1:String) : void
      {
         m_fromPlayerName = param1;
      }
      
      override public function get isSingle() : Boolean
      {
         return false;
      }
      
      override public function get title() : String
      {
         return "好友申请";
      }
      
      override public function get content() : String
      {
         return "<font color=\'#fef69a\' size=\'12\'>" + m_fromPlayerName + "</font>申请加你为好友，是否同意？";
      }
      
      override public function onOk(param1:Object = null) : void
      {
         Send.respAddFriend(this.m_fromPlayerId,true);
      }
      
      override public function onCancel() : void
      {
         Send.respAddFriend(this.m_fromPlayerId,false);
      }
   }
}

