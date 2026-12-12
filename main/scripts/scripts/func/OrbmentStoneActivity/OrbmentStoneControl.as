package func.OrbmentStoneActivity
{
   public class OrbmentStoneControl
   {
      
      private static var m_instance:OrbmentStoneControl;
      
      private var m_panel:OrbmentStoneActivityPanel;
      
      private var m_crystal:OrbmentStoneCrystalPanel;
      
      public var m_activityList:Array;
      
      public var m_activityDay:int;
      
      public var m_stoneNums:int;
      
      public var m_getReward:int;
      
      public function OrbmentStoneControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : OrbmentStoneControl
      {
         if(!m_instance)
         {
            m_instance = new OrbmentStoneControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new OrbmentStoneActivityPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         OrbmentStoneActivitySend.requestAllData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function openCrystalPanel(param1:int) : void
      {
         if(!m_crystal)
         {
            m_crystal = new OrbmentStoneCrystalPanel();
         }
         m_crystal.setData(param1);
         if(!m_crystal.isPopUp)
         {
            m_crystal.show();
         }
         m_crystal.update();
      }
      
      public function updateCrystalPanel() : void
      {
         if(m_crystal)
         {
            m_crystal.update();
         }
      }
      
      public function closeCrystalPanel() : void
      {
         if(m_crystal && m_crystal.isPopUp)
         {
            m_crystal.hide();
         }
      }
      
      public function resetData(param1:int, param2:int, param3:int) : void
      {
         m_activityDay = param1;
         m_stoneNums = param2;
         m_getReward = param3;
      }
   }
}

