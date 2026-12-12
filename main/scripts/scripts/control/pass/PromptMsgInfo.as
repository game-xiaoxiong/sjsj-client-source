package control.pass
{
   import control.prompt.message.AbsPromptMessage;
   
   public class PromptMsgInfo extends AbsPromptMessage
   {
      
      public function PromptMsgInfo()
      {
         super();
         m_type = 1;
      }
      
      override public function get content() : String
      {
         return "背包满，奖励已发送到邮箱了！";
      }
      
      override public function get yesLabel() : String
      {
         return "我知道了";
      }
      
      override public function get title() : String
      {
         return "邮件提示";
      }
   }
}

