package func.signIn
{
   import control.prompt.message.AbsPromptMessage;
   
   public class PromptMsgBlessReward extends AbsPromptMessage
   {
      
      public function PromptMsgBlessReward()
      {
         super();
         m_type = 3;
      }
      
      override public function get title() : String
      {
         return "新春祝福";
      }
      
      override public function get content() : String
      {
         return "祝福领好礼，明天再来哦！";
      }
      
      override public function get okLabel() : String
      {
         return "好";
      }
   }
}

