package control.catchCat
{
   import cfg.Global;
   import control.HintTextControl;
   import control.MoneyControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.catchCat.Send;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class CatchCatReopenPanel extends F_window
   {
      
      private var m_textReOpenCost:F_label;
      
      private var m_textCompleteCost:F_label;
      
      private var m_btnComplete:F_button;
      
      private var m_btnBuy:F_button;
      
      private var m_index:int;
      
      public function CatchCatReopenPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["CatchCat"];
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_CatchCatReOpen_Mc") as MovieClip;
         m_textReOpenCost = new F_label(m_mainView["fla_textReOpenCost"] as TextField);
         m_textCompleteCost = new F_label(m_mainView["fla_textCompleteCost"] as TextField);
         m_btnComplete = new F_button(m_mainView["fla_btnComplete"] as SimpleButton);
         m_btnBuy = new F_button(m_mainView["fla_btnBuy"] as SimpleButton);
         m_btnComplete.addEventListener("click",onComplete);
         m_btnBuy.addEventListener("click",onReopen);
         super.createChildren();
      }
      
      public function setIndex(param1:int) : void
      {
         this.m_index = param1;
      }
      
      private function onComplete(param1:MouseEvent) : void
      {
         if(MoneyControl.getInstance().getMoneyByType(3) < 5)
         {
            HintTextControl.getInstance().showMsgById(903);
            return;
         }
         Send.sendBuyHide(this.m_index,2);
         this.hide();
      }
      
      private function onReopen(param1:MouseEvent) : void
      {
         if(MoneyControl.getInstance().getMoneyByType(3) < 2)
         {
            HintTextControl.getInstance().showMsgById(903);
            return;
         }
         Send.sendBuyHide(this.m_index,1);
         this.hide();
      }
   }
}

