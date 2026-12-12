package ui.login
{
   import control.GameStateControl;
   import control.prompt.message.AbsPromptMessage;
   
   public class PromptMsgSwitchCreateRole extends AbsPromptMessage
   {
      
      public function PromptMsgSwitchCreateRole()
      {
         super();
         m_type = 3;
      }
      
      override public function get content() : String
      {
         return "您暂无已创建角色，请创建一个角色";
      }
      
      override public function onOk(param1:Object = null) : void
      {
         GameStateControl.getInstance().switchState(5);
      }
      
      override public function onClose() : void
      {
         this.onOk();
      }
   }
}

