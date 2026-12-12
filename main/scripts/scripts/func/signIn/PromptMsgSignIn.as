package func.signIn
{
   import control.prompt.message.AbsPromptMessage;
   
   public final class PromptMsgSignIn extends AbsPromptMessage
   {
      
      public function PromptMsgSignIn()
      {
         super();
         m_type = 3;
      }
      
      override public function get title() : String
      {
         return "签到成功";
      }
      
      override public function get content() : String
      {
         return "9月29日-10月10日每天登录神将世界进行签到，累计签到可领取不同奖励。";
      }
      
      override public function onOk(param1:Object = null) : void
      {
      }
      
      override public function get okLabel() : String
      {
         return "去领奖";
      }
   }
}

