package ui.backpack.Msg
{
   import control.gp.GPControl;
   import control.prompt.message.AbsPromptMessage;
   import ui.backpack.BackpackControl;
   
   public class PromptMsgBackpackFull extends AbsPromptMessage
   {
      
      private var m_price:int;
      
      public function PromptMsgBackpackFull()
      {
         super();
      }
      
      override public function get type() : int
      {
         return 1;
      }
      
      override public function get title() : String
      {
         return "提示";
      }
      
      override public function get content() : String
      {
         return "背包空间不足，请整理或扩展背包";
      }
      
      override public function get yesLabel() : String
      {
         return "整理背包";
      }
      
      override public function get noLabel() : String
      {
         return "扩展背包";
      }
      
      override public function onYes(param1:Object = null) : void
      {
         BackpackControl.getInstance().tidyBackpack();
         BackpackControl.getInstance().openPanel();
      }
      
      override public function onNo() : void
      {
         GPControl.getInstance().openQuickPayPanel();
      }
   }
}

