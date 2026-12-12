package ui.activity
{
   import control.prompt.message.AbsPromptMessage;
   
   public class PromptMsgCanCallBack extends AbsPromptMessage
   {
      
      protected var m_closeCallBack:Function;
      
      public function PromptMsgCanCallBack(param1:String = "", param2:String = "", param3:uint = 1, param4:Function = null)
      {
         super();
         m_msg = param1;
         m_title = param2;
         m_type = param3;
         m_yesCallBack = param4;
         m_isModal = true;
         m_width = 310;
      }
      
      override public function get title() : String
      {
         if(Boolean(m_title) && m_title != "")
         {
            return m_title;
         }
         return "提示信息";
      }
      
      override public function get cancelLabel() : String
      {
         if(Boolean(m_noLabel) && m_noLabel != "")
         {
            return m_noLabel;
         }
         return "取消";
      }
      
      override public function get okLabel() : String
      {
         if(Boolean(m_yesLabel) && m_yesLabel != "")
         {
            return m_yesLabel;
         }
         return "确定";
      }
      
      override public function get noLabel() : String
      {
         return this.cancelLabel;
      }
      
      override public function get yesLabel() : String
      {
         return this.okLabel;
      }
      
      override public function get content() : String
      {
         return m_msg;
      }
      
      override public function onCheckBox(param1:Boolean) : void
      {
         if(m_boxCallBack != null)
         {
            m_boxCallBack(param1);
         }
      }
      
      override public function onOk(param1:Object = null) : void
      {
         if(m_yesCallBack != null)
         {
            m_yesCallBack();
         }
      }
      
      override public function onNo() : void
      {
         if(m_noCallBack != null)
         {
            m_noCallBack();
         }
      }
      
      override public function onYes(param1:Object = null) : void
      {
         this.onOk(param1);
      }
      
      override public function onCancel() : void
      {
         this.onNo();
      }
      
      override public function onClose() : void
      {
         if(this.m_closeCallBack != null)
         {
            this.m_closeCallBack();
            return;
         }
         this.onCancel();
      }
      
      public function set tipContent(param1:String) : void
      {
         m_tips = param1;
      }
      
      public function set closeCallBack(param1:Function) : void
      {
         this.m_closeCallBack = param1;
      }
   }
}

