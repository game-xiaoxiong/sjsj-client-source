package func.VeteranReturn
{
   import cfg.Global;
   import control.MoneyControl;
   import event.LocalEvent;
   import flash.display.SimpleButton;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class VeteranReturnShopPanel extends CommonWindow
   {
      
      private static var SOUL_ID:Array = [10060,10209,10046,10176];
      
      public static var GIFT_PACK_ITEM:Array = [22546,22547,22548,22549,22550,22551,22552,22553,22554,22555,22556,22557];
      
      private var m_btnSure:SimpleButton;
      
      private var m_vecSoulBtn:Vector.<F_button>;
      
      private var m_soulId:int = 0;
      
      private var m_txtGold:F_label;
      
      private var m_txtTael:F_label;
      
      public function VeteranReturnShopPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:VeteranReturnMallGrid = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         this.m_mainView.x = 43;
         m_txtGold = new F_label(m_mainView["fla_txtGold"]);
         m_txtTael = new F_label(m_mainView["fla_txtTael"]);
         _loc1_ = 0;
         while(_loc1_ < 12)
         {
            _loc2_ = new VeteranReturnMallGrid(_loc1_,m_mainView["fla_mcMallItem" + _loc1_]);
            _loc2_.setData();
            _loc1_++;
         }
         Global.g_LocalEvents.addEventListener("updateGameMoney",onUpdateMoney);
      }
      
      private function onUpdateMoney(param1:LocalEvent) : void
      {
         this.m_txtGold.text = MoneyControl.getInstance().gold.toString();
         this.m_txtTael.text = MoneyControl.getInstance().tael.toString();
      }
      
      private function refreshPage() : void
      {
         onUpdateMoney(null);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "VeteranReturn";
         mainViewClass = "VeteranReturn_Shop";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         refreshPage();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
   }
}

