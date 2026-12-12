package func.godvalley
{
   import control.gp.GPControl;
   import control.practiceTower.PracticeTowerControl;
   import control.room.RoomControl;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.adventure.AdventureMapContorl;
   
   public class GodValleyController
   {
      
      private static var m_instance:GodValleyController;
      
      private var m_godValley:GodValleyPanel;
      
      public function GodValleyController()
      {
         super();
      }
      
      public static function get instance() : GodValleyController
      {
         if(m_instance == null)
         {
            m_instance = new GodValleyController();
         }
         return m_instance;
      }
      
      public function onOpenGodValley() : void
      {
         if(m_godValley == null)
         {
            m_godValley = new GodValleyPanel();
         }
         if(!m_godValley.isPopUp)
         {
            m_godValley.show();
         }
         closeModule();
      }
      
      private function closeModule() : void
      {
         ModuleManager.getInstance().closePanel(StaticModule.name_HunterSoul);
         ModuleManager.getInstance().closePanel(StaticModule.name_SoulPalace);
         PracticeTowerControl.getInstance().closePanel();
         GPControl.getInstance().closePanel();
         AdventureMapContorl.getInstance().closePanel();
         if(RoomControl.getInstance().isRoomList())
         {
            RoomControl.getInstance().closePanel();
         }
         ModuleManager.getInstance().closePanel(StaticModule.name_SoulCatch);
         ModuleManager.getInstance().closePanel(StaticModule.name_SkillLearn);
         ModuleManager.getInstance().closePanel(StaticModule.name_SoulLevelUp);
      }
   }
}

