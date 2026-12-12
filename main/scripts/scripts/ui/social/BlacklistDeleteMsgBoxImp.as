package ui.social
{
   import cfg.Global;
   import control.prompt.message.AbsPromptMessage;
   import data.GameData;
   import data.IroleData;
   import data.RoleData;
   import event.FriendListEvent;
   import net.protocol.chat.Send;
   import ui.chat.ChatPrompt;
   import ui.prompt.PromptControl;
   
   public final class BlacklistDeleteMsgBoxImp extends AbsPromptMessage
   {
      
      private var player:RoleData;
      
      public function BlacklistDeleteMsgBoxImp(param1:IroleData)
      {
         super();
         this.player = RoleData(param1);
         this.m_type = 4;
      }
      
      override public function get title() : String
      {
         return "黑名单删除";
      }
      
      override public function get content() : String
      {
         return "您是否要从黑名单中删除" + this.player.name + "？";
      }
      
      override public function onOk(param1:Object = null) : void
      {
         var _loc2_:String = this.player.name;
         Send.delBlacklist(this.player.id,_loc2_);
         GameData.g_blackList.remove(_loc2_);
         ChatPrompt.showName(_loc2_ + "已经从您的黑名单移除。",_loc2_,this.player.id);
         PromptControl.getInstance().autoDestroyText(_loc2_ + "已经从您的黑名单移除。");
         Global.g_LocalEvents.dispatchEvent(new FriendListEvent("black_list_update",_loc2_));
         this.player = null;
      }
      
      override public function onCancel() : void
      {
         this.player = null;
      }
   }
}

