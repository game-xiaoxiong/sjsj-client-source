package ui.login
{
   import control.net.NetGameControl;
   import control.prompt.message.AbsPromptMessage;
   import control.ui.UILoginControl;
   
   public final class PromptMsgForceLogin extends AbsPromptMessage
   {
      
      public function PromptMsgForceLogin()
      {
         super();
         m_type = 2;
      }
      
      override public function get title() : String
      {
         return "";
      }
      
      override public function get content() : String
      {
         return "该帐号已在别处登录，是否强制登录？";
      }
      
      override public function onYes(param1:Object = null) : void
      {
         NetGameControl.getInstance().isForceLogin = true;
         NetGameControl.getInstance().connect(null);
      }
      
      override public function onNo() : void
      {
         UILoginControl.getInstance().returnLogin();
      }
   }
}

