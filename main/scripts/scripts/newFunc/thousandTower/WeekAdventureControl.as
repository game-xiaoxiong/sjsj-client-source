package newFunc.thousandTower
{
   import func.mission.MissionModule;
   import ui.PopUpControl;
   
   public class WeekAdventureControl
   {
      
      private static var m_instance:WeekAdventureControl;
      
      public static var WEEK_ADVENTURE_ID:Array = [280012,280002,280032,280022];
      
      private var m_panel:WeekAdventurePanel;
      
      public function WeekAdventureControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : WeekAdventureControl
      {
         if(!m_instance)
         {
            m_instance = new WeekAdventureControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new WeekAdventurePanel();
         }
         if(!this.m_panel.isPopUp)
         {
            this.m_panel.show();
         }
         MissionModule.getInstance().hideMissionListPanel();
      }
      
      public function updatePanel() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.updatePanel();
         }
      }
      
      public function showWeekAdventruePanel(param1:Boolean) : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.visible = param1;
            if(param1)
            {
               PopUpControl.showMask();
            }
            else
            {
               PopUpControl.hideMask();
            }
         }
      }
      
      public function checkWeekAdventureIsPop() : Boolean
      {
         return this.m_panel && this.m_panel.isPopUp;
      }
   }
}

