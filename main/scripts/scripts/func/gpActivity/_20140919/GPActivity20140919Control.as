package func.gpActivity._20140919
{
   import net.protocol.activity.Send;
   
   public class GPActivity20140919Control
   {
      
      private static var g_instance:GPActivity20140919Control;
      
      private var m_gpActivityPanel:GPActivity20140919Panel;
      
      public function GPActivity20140919Control()
      {
         super();
      }
      
      public static function getInstance() : GPActivity20140919Control
      {
         if(!g_instance)
         {
            g_instance = new GPActivity20140919Control();
            Send.requestGPRewardData();
         }
         return g_instance;
      }
      
      public function openGPActivityPanel() : void
      {
         if(!m_gpActivityPanel)
         {
            m_gpActivityPanel = new GPActivity20140919Panel();
         }
         Send.requestGPRewardData();
         if(!m_gpActivityPanel.isPopUp)
         {
            m_gpActivityPanel.show();
         }
      }
   }
}

