package func.leavePassGuide
{
   import cfg.Global;
   import cfg.staticCFG;
   import event.GameEvent;
   import flash.display.MovieClip;
   import wx.core.UIComponent;
   
   public class LeavePassGuideControl
   {
      
      private static var g_instance:LeavePassGuideControl;
      
      private var m_content:UIComponent;
      
      private var m_guideTip:MovieClip;
      
      public function LeavePassGuideControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("LeavePassGuideControl是单例");
         }
         initName();
      }
      
      public static function getInstance() : LeavePassGuideControl
      {
         if(g_instance == null)
         {
            g_instance = new LeavePassGuideControl();
         }
         return g_instance;
      }
      
      private function initName() : void
      {
         m_content = new UIComponent();
         this.m_guideTip = Global.g_ResourcesManager.getResForDisObj("Fla_LeavePass_Mc") as MovieClip;
         this.m_guideTip.y -= 16;
         this.m_content.mouseEnabled = false;
         this.m_content.mouseChildren = false;
         m_guideTip.stop();
         m_content.addChild(m_guideTip);
      }
      
      public function showGuide() : void
      {
         if(staticCFG.currentFightArea == 7 || staticCFG.currentFightArea == 4 || staticCFG.currentFightArea == 5)
         {
            m_content.show();
            m_guideTip.play();
            Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         }
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         if(!(staticCFG.currentFightArea == 7 || staticCFG.currentFightArea == 4 || staticCFG.currentFightArea == 5))
         {
            this.hideGuide();
         }
      }
      
      public function hideGuide() : void
      {
         this.m_content.hide();
         m_guideTip.stop();
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
   }
}

