package ui.vip
{
   import control.gp.GPControl;
   import control.prompt.message.AbsPromptMessage;
   
   public class PromptMsgRenewVIP extends AbsPromptMessage
   {
      
      private var m_flag:int;
      
      public function PromptMsgRenewVIP(param1:int)
      {
         super();
         m_type = 1;
         this.m_isModal = true;
         this.m_flag = param1;
      }
      
      override public function get isSingle() : Boolean
      {
         return true;
      }
      
      override public function get title() : String
      {
         return "GP续费";
      }
      
      override public function get content() : String
      {
         var _loc2_:String = null;
         if(this.m_flag == 0)
         {
            _loc2_ = "您的GP即将到期，快去续费吧！";
         }
         else if(this.m_flag == 1)
         {
            _loc2_ = "您的GP到期了，快去续费吧！";
         }
         return _loc2_;
      }
      
      override public function get yesLabel() : String
      {
         return "现在就去";
      }
      
      override public function get noLabel() : String
      {
         return "取消";
      }
      
      override public function onYes(param1:Object = null) : void
      {
         super.onYes();
         GPControl.getInstance().openPanel();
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

