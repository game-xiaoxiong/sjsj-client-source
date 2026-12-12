package newFunc.dessertIsland
{
   import net.protocol.fishinginsongjiang.FishingInSongJiangSend;
   import newFunc.miaoStore.MiaoStorePanel;
   
   public class DessertIslandControl
   {
      
      private static var m_instance:DessertIslandControl;
      
      private var m_panel:DessertIslandPanel;
      
      private var m_miaoPanel:MiaoStorePanel;
      
      public function DessertIslandControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : DessertIslandControl
      {
         if(!m_instance)
         {
            m_instance = new DessertIslandControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new DessertIslandPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            FishingInSongJiangSend.requestFoodFinishingData();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function removeRandomReward() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.removeRandomReward();
         }
      }
      
      public function oPenShiGuang() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.isShow();
         }
      }
      
      public function openMiaoPanel() : void
      {
         if(!m_miaoPanel)
         {
            m_miaoPanel = new MiaoStorePanel();
         }
         if(!m_miaoPanel.isPopUp)
         {
            m_miaoPanel.show();
            FishingInSongJiangSend.requestFoodFinishingData();
         }
      }
      
      public function closeMiaoPanel() : void
      {
         if(m_miaoPanel && m_miaoPanel.isPopUp)
         {
            m_miaoPanel.hide();
         }
      }
      
      public function updateMiaoPage1() : void
      {
         if(m_miaoPanel && m_miaoPanel.isPopUp)
         {
            m_miaoPanel.update();
         }
      }
      
      public function updateMiaoButton() : void
      {
         if(m_miaoPanel && m_miaoPanel.isPopUp)
         {
            m_miaoPanel.removebtnCost();
         }
      }
      
      public function updateMiaoPage2() : void
      {
         if(m_miaoPanel && m_miaoPanel.isPopUp)
         {
            m_miaoPanel.update2();
         }
      }
   }
}

