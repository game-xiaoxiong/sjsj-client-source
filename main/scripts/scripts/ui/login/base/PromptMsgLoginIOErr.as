package ui.login.base
{
   import Loading.AdvertiseControl;
   import control.prompt.message.AbsPromptMessage;
   
   public class PromptMsgLoginIOErr extends AbsPromptMessage
   {
      
      public function PromptMsgLoginIOErr()
      {
         super();
         m_type = 1;
      }
      
      override public function get title() : String
      {
         return "断线重连";
      }
      
      override public function get content() : String
      {
         return "与登陆服务器链接发生错误，请点击“确定”刷新重试。";
      }
      
      override public function onYes(param1:Object = null) : void
      {
         AdvertiseControl.returnLogin();
      }
      
      override public function onNo() : void
      {
      }
      
      override public function get noLabel() : String
      {
         return "取消";
      }
      
      override public function get yesLabel() : String
      {
         return "确定";
      }
   }
}

