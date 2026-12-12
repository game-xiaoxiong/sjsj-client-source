package func.nation.invest
{
   import addiction.AddictionCheck;
   import cfg.Global;
   import common.php_interface.PayJs;
   import control.MoneyControl;
   import data.ButtonLogCfg;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.nation.Send;
   import uiComponent.window.F_window;
   
   public class NationInvestConfirm extends F_window
   {
      
      private var m_btnOK:SimpleButton;
      
      public function NationInvestConfirm()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["NationFoundedInvest"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Nation_Invest_Confirm") as MovieClip;
         m_btnOK = m_mainView["fla_btnOK"] as SimpleButton;
         m_btnOK.addEventListener("click",onOK);
         super.createChildren();
      }
      
      private function onOK(param1:MouseEvent) : void
      {
         this.windowClose();
         if(MoneyControl.getInstance().chargeGold < 100)
         {
            AddictionCheck.showPayViewCheck();
         }
         else
         {
            Send.requestNationInvestSet();
         }
      }
      
      private function goCharge() : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Charge_LackOfGold]));
         PayJs.ShowPayView();
      }
   }
}

