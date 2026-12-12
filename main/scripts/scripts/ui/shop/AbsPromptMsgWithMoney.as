package ui.shop
{
   import control.HintTextControl;
   import control.MoneyControl;
   import control.practiceTower.PracticeTowerControl;
   import control.prompt.message.AbsPromptMessage;
   import func.mallActivity.MallMainViewControl;
   
   public class AbsPromptMsgWithMoney extends AbsPromptMessage
   {
      
      protected var m_silver:int;
      
      protected var m_useSilver:int;
      
      protected var m_store:int;
      
      public function AbsPromptMsgWithMoney()
      {
         super();
         this.m_silver = MoneyControl.getInstance().sycee;
         this.m_store = MoneyControl.getInstance().store;
      }
      
      override public function get type() : int
      {
         return 4;
      }
      
      override public function get content() : String
      {
         return "当前绑定铜币不足，是否选用铜币支付？";
      }
      
      override public function onOk(param1:Object = null) : void
      {
         if(this.m_silver + this.m_store < this.m_useSilver && this.m_silver < this.m_useSilver || this.m_silver <= 0)
         {
            HintTextControl.getInstance().showMsgById(907,openConquer);
            return;
         }
         this.sendWay();
      }
      
      private function openConquer() : void
      {
         MallMainViewControl.getInstance().closeMallMainView();
         PracticeTowerControl.getInstance().onOpenConquer();
      }
      
      protected function sendWay() : void
      {
      }
   }
}

