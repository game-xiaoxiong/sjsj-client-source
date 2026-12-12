package soulCatch.base
{
   import control.prompt.PromptWindowControl;
   import control.prompt.message.AbsPromptMessage;
   import module.StaticModule;
   
   public class PromptMsgBag extends AbsPromptMessage
   {
      
      public function PromptMsgBag()
      {
         super();
         m_type = PromptWindowControl.PROMPT_TYPE_YES;
      }
      
      override public function get title() : String
      {
         return "提示信息";
      }
      
      override public function get content() : String
      {
         return "背包装满啦！赶快【整理】背包， 或者【出售】不需要的东西吧~";
      }
      
      override public function onYes(param1:Object = null) : void
      {
         StaticModule.BackPackModule.openOrClosePanel();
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
         return "马上清理";
      }
   }
}

