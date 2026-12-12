package soulCatch.base
{
   import control.prompt.PromptWindowControl;
   import control.prompt.message.AbsPromptMessage;
   
   public final class PromptMsgKillSoul extends AbsPromptMessage
   {
      
      public function PromptMsgKillSoul()
      {
         super();
         m_type = PromptWindowControl.PROMPT_TYPE_YES;
      }
      
      override public function get title() : String
      {
         return "";
      }
      
      override public function get content() : String
      {
         return "在战魂殿中战胜该武魂才能进行猎魂";
      }
      
      override public function get yesLabel() : String
      {
         return "确 定";
      }
      
      override public function get noLabel() : String
      {
         return "取 消";
      }
      
      override public function onYes(param1:Object = null) : void
      {
      }
      
      override public function onNo() : void
      {
      }
   }
}

