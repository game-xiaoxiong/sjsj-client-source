package func.GPTimeOver
{
   import cfg.Global;
   import control.gp.GPControl;
   import data.vip.VipEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class GPTimeOverPanel extends F_window
   {
      
      private var m_textDays:F_label;
      
      private var m_btnView:SimpleButton;
      
      private var m_btnRenew:SimpleButton;
      
      public function GPTimeOverPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["GPTimeOver","GPIntroduce_TimeOut"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
         m_textDays.text = GPControl.getInstance().myGPData.vipDays.toString();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_GP_TimeOver") as MovieClip;
         m_textDays = new F_label(m_mainView["fla_textDays"] as TextField);
         m_textDays.text = GPControl.getInstance().myGPData.vipDays.toString();
         m_btnView = m_mainView["fla_btnOverView"] as SimpleButton;
         m_btnRenew = m_mainView["fla_btnRenew"] as SimpleButton;
         m_btnView.addEventListener("click",onView);
         m_btnRenew.addEventListener("click",onRenew);
         super.createChildren();
      }
      
      private function onView(param1:MouseEvent) : void
      {
         GPControl.getInstance().openPanel();
      }
      
      private function onRenew(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
      }
   }
}

