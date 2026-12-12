package func.lantern.ui
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.lantern.FestiveLanternControl;
   import func.lantern.floatItem.FloatItemControl;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class FestiveLanternRiver extends F_window
   {
      
      private var m_btnMake:SimpleButton;
      
      private var m_txtLanternCount:F_label;
      
      private var m_txtMoneyCount:F_label;
      
      private var m_txtGuessCount:F_label;
      
      public function FestiveLanternRiver()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_barType = 2;
         m_resourceList = ["LanternRiddles"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_Lantern_River_Mc") as MovieClip;
         FloatItemControl.getInstance().initParent(m_mainView);
         m_btnMake = m_mainView["fla_btnMakeLantern"] as SimpleButton;
         m_txtLanternCount = new F_label(m_mainView["fla_txtLanternCount"] as TextField);
         m_txtMoneyCount = new F_label(m_mainView["fla_txtMoneyCount"] as TextField);
         m_txtGuessCount = new F_label(m_mainView["fla_txtGuessCount"] as TextField);
         m_txtLanternCount.bold = true;
         m_txtMoneyCount.bold = true;
         m_txtGuessCount.bold = true;
         super.createChildren();
         this.updatePanel();
         this.addAllListener();
      }
      
      private function addAllListener() : void
      {
         m_btnMake.addEventListener("click",onMake);
         FloatItemControl.getInstance().start();
      }
      
      private function removeAllListener() : void
      {
         m_btnMake.removeEventListener("click",onMake);
         FloatItemControl.getInstance().stop();
      }
      
      private function onMake(param1:MouseEvent) : void
      {
         FestiveLanternControl.getInstance().openPanelMake();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.addAllListener();
         this.updatePanel();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         this.removeAllListener();
      }
      
      public function updatePanel() : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         m_txtLanternCount.text = "x" + FestiveLanternControl.getInstance().getPropCountByType(30089).toString();
         m_txtMoneyCount.text = "x" + FestiveLanternControl.getInstance().getPropCountByType(30138).toString();
         m_txtGuessCount.text = 10 - FestiveLanternControl.getInstance().curTimes + "/" + 10;
      }
   }
}

