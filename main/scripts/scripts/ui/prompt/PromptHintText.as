package ui.prompt
{
   import cfg.Global;
   import control.HintTextControl;
   import control.prompt.IPromptHintMsg;
   import data.HintTextData;
   import data.taskData.TaskDataUtil;
   import event.LocalEvent;
   import ui.activity.PromptMsgCanCallBack;
   
   public class PromptHintText extends PromptMsgCanCallBack implements IPromptHintMsg
   {
      
      private var m_id:int;
      
      private var m_data:HintTextData;
      
      public function PromptHintText(param1:HintTextData)
      {
         super();
         m_data = param1;
         m_id = m_data.id;
         m_title = m_data.title;
         m_msg = TaskDataUtil.convertTextColor(m_data.text);
         m_tips = m_data.tips;
         m_yesCallBack = m_data.callBack;
         if(param1.btnLab)
         {
            m_btnlab = m_data.btnLab;
            if(m_btnlab.length > 1)
            {
               m_yesLabel = m_btnlab[0];
               m_noLabel = m_btnlab[1];
               m_type = 4;
            }
            else
            {
               m_yesLabel = m_btnlab[0];
               m_type = 3;
            }
         }
      }
      
      override public function get isSingle() : Boolean
      {
         if(m_id == 607)
         {
            return false;
         }
         return true;
      }
      
      override public function get type() : int
      {
         return m_type;
      }
      
      override public function get tipContent() : String
      {
         return m_tips;
      }
      
      override public function get content() : String
      {
         return this.m_msg;
      }
      
      override public function onCancel() : void
      {
         var _loc1_:Function = null;
         _loc1_ = HintTextControl.getInstance().getCallBackByName(m_noLabel);
         if(_loc1_ != null)
         {
            _loc1_();
         }
      }
      
      override public function onOk(param1:Object = null) : void
      {
         if(m_yesCallBack == null)
         {
            m_yesCallBack = HintTextControl.getInstance().getCallBackByName(m_yesLabel);
         }
         if(m_yesCallBack != null)
         {
            m_yesCallBack();
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("GAMETEXT_EVENT",this.m_id));
      }
   }
}

