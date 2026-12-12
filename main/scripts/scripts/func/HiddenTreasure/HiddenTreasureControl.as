package func.HiddenTreasure
{
   public class HiddenTreasureControl
   {
      
      private static var m_instance:HiddenTreasureControl;
      
      private var m_panel:HiddenTreasurePanel;
      
      public var nums:int = 0;
      
      public var exchangeList:Array;
      
      public function HiddenTreasureControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : HiddenTreasureControl
      {
         if(!m_instance)
         {
            m_instance = new HiddenTreasureControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new HiddenTreasurePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         HiddenTreasureSend.requestAllData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
   }
}

