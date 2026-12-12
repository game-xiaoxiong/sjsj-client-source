package func.handBook.ui.soulHall
{
   import control.prompt.message.AbsPromptMessage;
   import func.handBook.HandBookModule;
   
   public class PromptMsgHallSave extends AbsPromptMessage
   {
      
      public function PromptMsgHallSave()
      {
         super();
         m_type = 4;
      }
      
      override public function get title() : String
      {
         return "提示";
      }
      
      override public function get content() : String
      {
         return "是否要保存耀武厅当前展示？";
      }
      
      override public function onOk(param1:Object = null) : void
      {
         HandBookHallControl.getInstance().saveDisplayList();
         HandBookModule.getInstance().closePanel();
      }
      
      override public function onCancel() : void
      {
         HandBookHallControl.getInstance().saveDisplayList(false);
         HandBookModule.getInstance().closePanel();
      }
   }
}

