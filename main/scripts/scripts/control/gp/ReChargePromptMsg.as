package control.gp
{
   import control.MoneyControl;
   import control.prompt.PromptWindowControl;
   import control.prompt.message.AbsPromptMessage;
   
   public class ReChargePromptMsg extends AbsPromptMessage
   {
      
      private var m_tab:int;
      
      private var m_gold:int;
      
      private var m_iRule:int;
      
      public function ReChargePromptMsg()
      {
         super();
         m_type = 2;
      }
      
      override public function get isModal() : Boolean
      {
         return true;
      }
      
      override public function get title() : String
      {
         return "开通GP";
      }
      
      override public function get yesLabel() : String
      {
         return "确定";
      }
      
      override public function get noLabel() : String
      {
         return "取消";
      }
      
      public function set contain(param1:int) : void
      {
         m_tab = param1;
         m_gold = GPControl.getInstance().getCardData(param1).gold;
      }
      
      override public function get content() : String
      {
         var _loc1_:String = null;
         switch(m_tab - 1)
         {
            case 0:
               _loc1_ = "确认花费" + m_gold + "元宝，开通一个月GP。";
               break;
            case 1:
               _loc1_ = "确认花费" + m_gold + "元宝，开通三个月GP。";
               break;
            case 2:
               _loc1_ = "确认花费" + m_gold + "元宝，开通半年GP。";
               break;
            case 3:
               _loc1_ = "确认花费" + m_gold + "元宝，开通十二个月GP。";
         }
         return _loc1_;
      }
      
      override public function onYes(param1:Object = null) : void
      {
         var _loc3_:NoGlodPromptMsg = null;
         super.onYes();
         var _loc2_:int = m_gold;
         if(MoneyControl.getInstance().gold < _loc2_)
         {
            _loc3_ = new NoGlodPromptMsg();
            PromptWindowControl.getInstance().prompt(_loc3_);
         }
         else
         {
            GPControl.getInstance().requestBuyGP(m_tab);
         }
      }
      
      public function set iRule(param1:int) : void
      {
         m_iRule = param1;
      }
   }
}

