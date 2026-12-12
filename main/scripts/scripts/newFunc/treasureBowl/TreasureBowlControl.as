package newFunc.treasureBowl
{
   public class TreasureBowlControl
   {
      
      private static var m_instance:TreasureBowlControl;
      
      private var m_panel:TreasureBowl;
      
      public var rewardId:int;
      
      public var m_name:String;
      
      public var m_tel:String;
      
      public var m_address:String;
      
      public var m_id:int;
      
      public var m_size:String;
      
      public function TreasureBowlControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : TreasureBowlControl
      {
         if(!m_instance)
         {
            m_instance = new TreasureBowlControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new TreasureBowl();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         TreasureBowlSend.requestGetAllData(rewardId);
      }
      
      public function receiveAllDate(param1:String, param2:String, param3:String, param4:int, param5:String) : void
      {
         m_name = param1;
         m_tel = param2;
         m_address = param3;
         m_id = param4;
         m_size = param5;
         updatePanel();
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function updateText() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateText();
         }
         updatePanel();
      }
   }
}

