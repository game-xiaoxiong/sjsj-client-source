package ui.social
{
   import cfg.Global;
   import control.prompt.message.AbsPromptMessage;
   import control.ui.ChatMessageControl;
   import data.GameData;
   import data.IroleData;
   import data.RoleData;
   import event.FriendListEvent;
   import net.protocol.chat.Send;
   import ui.chat.ChatPrompt;
   import ui.prompt.PromptControl;
   import utils.SharedUtil;
   
   public final class FriendDeleteMsgBoxImp extends AbsPromptMessage
   {
      
      private var player:RoleData;
      
      public function FriendDeleteMsgBoxImp(param1:IroleData)
      {
         super();
         this.player = RoleData(param1);
         this.m_type = 4;
      }
      
      override public function get title() : String
      {
         return "好友删除";
      }
      
      override public function get content() : String
      {
         return "确定要删除好友<font color=\'#FF0000\'>" + this.player.name + "</font>吗？(删除后双方的亲密度被清零)";
      }
      
      override public function onOk(param1:Object = null) : void
      {
         var _loc2_:String = this.player.name;
         Send.delFriend(this.player.id,_loc2_);
         ChatMessageControl.getInstance().removeFriend(_loc2_);
         GameData.g_friendList.remove(_loc2_);
         ChatPrompt.showName("<font color=\'#FF0000\'>" + _loc2_ + "</font>已经从您的好友列表移除。",_loc2_,player.id);
         PromptControl.getInstance().autoDestroyText("<font color=\'#FF0000\'>" + _loc2_ + "</font>已经从您的好友列表移除。");
         SharedUtil.deleteChatMessage(this.player.name + "_" + GameData.me.name);
         Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_delete",_loc2_));
         this.player = null;
      }
      
      override public function onCancel() : void
      {
         this.player = null;
      }
   }
}

