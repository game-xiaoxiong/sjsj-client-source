package ui.login.base
{
   import Loading.AdvertiseControl;
   import control.prompt.message.AbsPromptMessage;
   
   public class PromptMsgLoginClose extends AbsPromptMessage
   {
      
      public function PromptMsgLoginClose()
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
         return "与登录服务器断开连接！点击确定重新连接！";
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

