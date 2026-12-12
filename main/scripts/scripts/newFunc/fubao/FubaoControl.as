package newFunc.fubao
{
   public class FubaoControl
   {
      
      private static var m_instance:FubaoControl;
      
      private var m_panel:FubaoPosterPanel;
      
      public var m_state:int;
      
      public function FubaoControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : FubaoControl
      {
         if(!m_instance)
         {
            m_instance = new FubaoControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new FubaoPosterPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         FubaoPosterSend.requestData();
      }
      
      public function update() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
      }
      
      public function reciveData(param1:int) : void
      {
         m_state = param1;
      }
   }
}

