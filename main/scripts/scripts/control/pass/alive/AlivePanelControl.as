package control.pass.alive
{
   import cfg.Global;
   import data.GameData;
   import event.GameEvent;
   import event.LocalEvent;
   import module.AbsModule;
   
   public class AlivePanelControl extends AbsModule
   {
      
      private static var m_instance:AlivePanelControl;
      
      private var m_sosPanel:PanelSOS;
      
      public function AlivePanelControl()
      {
         super();
         if(m_instance)
         {
            throw Error("AlivePanelControl can\'t be instance directly.");
         }
         init();
      }
      
      public static function getInstance() : AlivePanelControl
      {
         if(!m_instance)
         {
            m_instance = new AlivePanelControl();
         }
         return m_instance;
      }
      
      override public function init() : void
      {
         m_sosPanel = new PanelSOS();
         Global.g_LocalEvents.addEventListener("PLAYER_RELIVE",onPlayerRelive);
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         this.closeSos();
      }
      
      public function onPlayerRelive(param1:LocalEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(GameData.me.id == _loc2_)
         {
            this.closeSos();
         }
      }
      
      override public function openPanel() : void
      {
         if(!m_sosPanel.isPopUp)
         {
            m_sosPanel.show();
            m_sosPanel.move(300,60);
         }
         Global.g_LocalEvents.dispatchEvent(new GameEvent("NEW_GUIDE_DEAD_IN_PASS"));
      }
      
      public function closeSos() : void
      {
         if(m_sosPanel && m_sosPanel.isPopUp)
         {
            m_sosPanel.closeSelf();
         }
      }
      
      public function get sosPanel() : PanelSOS
      {
         return m_sosPanel;
      }
   }
}

