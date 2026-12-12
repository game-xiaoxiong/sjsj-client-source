package ui.soul
{
   import control.prompt.message.AbsPromptMessage;
   
   public class LackGridPromptMsg extends AbsPromptMessage
   {
      
      public function LackGridPromptMsg()
      {
         super();
         m_type = 3;
      }
      
      override public function get isSingle() : Boolean
      {
         return true;
      }
      
      override public function get title() : String
      {
         return "提示信息";
      }
      
      override public function get content() : String
      {
         return "封印武魂需要背包有1个空格哦，先清理背包";
      }
      
      override public function get yesLabel() : String
      {
         return "我知道了";
      }
      
      override public function onYes(param1:Object = null) : void
      {
         super.onYes();
      }
      
      override public function onNo() : void
      {
         super.onNo();
      }
      
      override public function onClose() : void
      {
         super.onClose();
      }
   }
}

