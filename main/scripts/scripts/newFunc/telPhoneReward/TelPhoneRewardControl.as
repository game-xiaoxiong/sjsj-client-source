package newFunc.telPhoneReward
{
   import func.specialReward.SpecialRewardControl;
   
   public class TelPhoneRewardControl
   {
      
      private static var m_instance:TelPhoneRewardControl;
      
      private var m_panel:TelPhoneRewardPanel;
      
      public function TelPhoneRewardControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : TelPhoneRewardControl
      {
         if(!m_instance)
         {
            m_instance = new TelPhoneRewardControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new TelPhoneRewardPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         SpecialRewardControl.getInstance().updateCount(118,0);
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
   }
}

