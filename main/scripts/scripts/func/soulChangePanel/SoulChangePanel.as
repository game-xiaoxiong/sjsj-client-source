package func.soulChangePanel
{
   import cfg.Global;
   import cfg.staticCFG;
   import event.GameEvent;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import ui.mainUI.SoulView;
   
   public class SoulChangePanel extends CommonWindow
   {
      
      private var m_soulView:SoulView;
      
      public function SoulChangePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_soulView = new SoulView(m_mainView["fla_mcSoulView"]);
         if(this.isPopUp)
         {
            m_soulView.openInit();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "soulChangePanel";
         mainViewClass = "SoulChangePanel_MainPanel_Mc";
         hasMask = false;
         m_barType = 2;
         moveable = true;
      }
      
      override public function show() : void
      {
         super.show();
         if(m_soulView)
         {
            m_soulView.openInit();
         }
         this.x = 0;
         this.y = 80;
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      override public function hide() : void
      {
         super.hide();
         if(m_soulView)
         {
            m_soulView.destroy();
         }
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea != 0)
         {
            this.hide();
         }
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
      }
   }
}

