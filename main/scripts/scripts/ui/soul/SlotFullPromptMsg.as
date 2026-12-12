package ui.soul
{
   import control.prompt.message.AbsPromptMessage;
   
   public class SlotFullPromptMsg extends AbsPromptMessage
   {
      
      public function SlotFullPromptMsg()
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
         return "Gphone只能装载4个武魂哦，先封印一个再使用新的武魂珠吧";
      }
      
      override public function get yesLabel() : String
      {
         return "确定";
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

