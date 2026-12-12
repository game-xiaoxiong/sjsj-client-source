package ui.preventIndulge
{
   import control.prompt.message.AbsPromptMessage;
   import control.ui.UILoginControl;
   
   public class PromptMsgPreventEnterGS extends AbsPromptMessage
   {
      
      private var m_restTime:int;
      
      public function PromptMsgPreventEnterGS(param1:int)
      {
         super();
         m_type = 3;
         m_restTime = param1;
         this.m_layer = 9;
         this.m_isModal = true;
      }
      
      override public function get title() : String
      {
         return "防沉迷提示";
      }
      
      override public function get content() : String
      {
         return "您的累计下线时间不满5个小时，为了您的健康，请先休息一下，稍后再登陆游戏。";
      }
      
      override public function get okLabel() : String
      {
         return "我知道了";
      }
      
      override public function onOk(param1:Object = null) : void
      {
         UILoginControl.getInstance().returnLogin();
      }
      
      override public function onClose() : void
      {
         UILoginControl.getInstance().returnLogin();
      }
   }
}

