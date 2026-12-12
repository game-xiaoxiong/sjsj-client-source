package newFunc.MoringStar
{
   public class MoringStarContral
   {
      
      private static var m_instance:MoringStarContral;
      
      private var m_panel:MoringStarPanel;
      
      public function MoringStarContral()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : MoringStarContral
      {
         if(!m_instance)
         {
            m_instance = new MoringStarContral();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new MoringStarPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
   }
}

