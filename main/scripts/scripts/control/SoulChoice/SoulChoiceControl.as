package control.SoulChoice
{
   import data.propData.PropBaseData;
   
   public class SoulChoiceControl
   {
      
      private static var g_instance:SoulChoiceControl;
      
      public var item:int;
      
      private var m_soulChoiceType:int;
      
      private var m_panel:SoulChoicePanel;
      
      private var m_propBaseData:PropBaseData;
      
      private var m_ballType:int;
      
      private var m_soulPanel:SoulSelectPanel;
      
      public var m_selectId:int;
      
      private var m_batchUsePanel:BatchUsePanel;
      
      public var m_batchItem:PropBaseData;
      
      private var m_itemGmTxtData:PropBaseData;
      
      private var m_itemGmTxtPanel:ItemGmTxtPanel;
      
      public function SoulChoiceControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : SoulChoiceControl
      {
         if(!g_instance)
         {
            g_instance = new SoulChoiceControl();
         }
         return g_instance;
      }
      
      public function get soulChoiceType() : int
      {
         return m_soulChoiceType;
      }
      
      public function openPanel(param1:int) : void
      {
         m_soulChoiceType = param1;
         if(!m_panel)
         {
            m_panel = new SoulChoicePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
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
            m_panel.refresh();
         }
      }
      
      public function get currentBallData() : PropBaseData
      {
         return m_propBaseData;
      }
      
      public function get currentBallType() : int
      {
         return m_ballType;
      }
      
      public function OpenSoulPanel(param1:PropBaseData) : void
      {
         m_propBaseData = param1;
         if(param1.usePanel > 3)
         {
            m_ballType = param1.usePanel - 3;
         }
         else
         {
            m_ballType = param1.usePanel;
         }
         if(!m_soulPanel)
         {
            m_soulPanel = new SoulSelectPanel();
         }
         if(!m_soulPanel.isPopUp)
         {
            m_soulPanel.show();
         }
         m_soulPanel.refresh();
      }
      
      public function closeSelectPanel() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.hide();
         }
      }
      
      public function OpenBatchUsePanel(param1:PropBaseData, param2:int = 0) : void
      {
         m_selectId = param2;
         m_batchItem = param1;
         if(!m_batchUsePanel)
         {
            m_batchUsePanel = new BatchUsePanel();
         }
         if(!m_batchUsePanel.isPopUp)
         {
            m_batchUsePanel.show();
         }
         m_batchUsePanel.refresh();
      }
      
      public function closeBatchUsePanel() : void
      {
         if(m_batchUsePanel && m_batchUsePanel.isPopUp)
         {
            m_batchUsePanel.hide();
         }
      }
      
      public function OpenItemGmTxtPanel(param1:PropBaseData) : void
      {
         m_itemGmTxtData = param1;
         if(!m_itemGmTxtPanel)
         {
            m_itemGmTxtPanel = new ItemGmTxtPanel();
         }
         if(!m_itemGmTxtPanel.isPopUp)
         {
            m_itemGmTxtPanel.show();
            m_itemGmTxtPanel.onOpen();
         }
         m_itemGmTxtPanel.refresh();
      }
      
      public function closeItemGmTxtPanel() : void
      {
         if(m_itemGmTxtPanel && m_itemGmTxtPanel.isPopUp)
         {
            m_itemGmTxtPanel.hide();
         }
      }
      
      public function itemGmTxtBtnEnabled() : void
      {
         if(m_itemGmTxtPanel && m_itemGmTxtPanel.isPopUp)
         {
            m_itemGmTxtPanel.onBtnEnabled();
         }
      }
   }
}

