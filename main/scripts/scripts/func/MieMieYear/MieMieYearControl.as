package func.MieMieYear
{
   import control.data.DataBackpackControl;
   import data.GameData;
   import func.MieMieYear.data.MieMieYearExchangeData;
   import func.MieMieYear.data.MieMieYearPinkBagData;
   import func.MieMieYear.data.MieMieYearRedBagTreeData;
   import func.MieMieYear.ui.MieMieYearPanelAnnounce;
   import func.MieMieYear.ui.MieMieYearRedBagHang;
   import func.MieMieYear.ui.MieMieYearRedBagOK;
   import func.MieMieYear.ui.MieMieYearRedBagRecord;
   import func.kingdom.other.OtherKingdomData;
   import ui.commonComponent.CommonActivityControl;
   import ui.commonComponent.CommonWindow;
   import ui.newGuide.NewGuideDataControl;
   
   public class MieMieYearControl extends CommonActivityControl
   {
      
      public static const ITEM_YANGPIJUAN:int = 18184;
      
      public static const ITEM_RED_BAG:int = 18182;
      
      public static const ITEM_PINK_BAG:int = 18183;
      
      public static const ITEM_HONGDENGLONG:int = 22056;
      
      private static var g_instance:MieMieYearControl;
      
      public static const PANEL_ANNOUNCE:int = 1;
      
      public static const PANEL_REDBAG:int = 21;
      
      public static const PANEL_REDBAG_OK:int = 22;
      
      public static const PANEL_REDBAG_RECORD:int = 23;
      
      private var m_dataExchange:MieMieYearExchangeData;
      
      private var m_kPinkBagTree:MieMieYearRedBagHang;
      
      private var m_kOtherKingdom:OtherKingdomData;
      
      private var m_kPinkBagData:MieMieYearPinkBagData;
      
      private var m_curPlayerTree:MieMieYearRedBagTreeData;
      
      private var m_selfPlayerTree:MieMieYearRedBagTreeData;
      
      public function MieMieYearControl()
      {
         if(g_instance == null)
         {
            super();
            return;
         }
         throw Error("单例");
      }
      
      public static function getInstance() : MieMieYearControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new MieMieYearControl();
         return g_instance;
      }
      
      public function get dataExchange() : MieMieYearExchangeData
      {
         if(m_dataExchange == null)
         {
            m_dataExchange = new MieMieYearExchangeData();
         }
         return m_dataExchange;
      }
      
      public function set dataExchange(param1:MieMieYearExchangeData) : void
      {
         m_dataExchange = param1;
      }
      
      public function getItemNum(param1:int) : int
      {
         switch(param1 - 22056)
         {
            case 0:
               return DataBackpackControl.getInstance().getCountBySubType(22056);
            default:
               return 0;
         }
      }
      
      override public function abs_createPanel(param1:int) : CommonWindow
      {
         switch(param1)
         {
            case 1:
               return new MieMieYearPanelAnnounce();
            case 21:
               m_kPinkBagTree = new MieMieYearRedBagHang();
               return m_kPinkBagTree;
            case 22:
               return new MieMieYearRedBagOK();
            case 23:
               return new MieMieYearRedBagRecord();
            default:
               return null;
         }
      }
      
      public function playerHangBag() : void
      {
         if(m_kPinkBagTree && m_kPinkBagTree.isPopUp)
         {
            m_kPinkBagTree.HangBagMovie();
         }
      }
      
      public function set otherKingdomData(param1:OtherKingdomData) : void
      {
         m_kOtherKingdom = param1;
      }
      
      public function get otherKingdomData() : OtherKingdomData
      {
         return m_kOtherKingdom;
      }
      
      public function get pinkBagData() : MieMieYearPinkBagData
      {
         if(!m_kPinkBagData)
         {
            m_kPinkBagData = new MieMieYearPinkBagData();
         }
         return m_kPinkBagData;
      }
      
      public function set pinkBagData(param1:MieMieYearPinkBagData) : void
      {
         m_kPinkBagData = param1;
      }
      
      public function get curPlayerTree() : MieMieYearRedBagTreeData
      {
         return m_curPlayerTree;
      }
      
      public function set curPlayerTree(param1:MieMieYearRedBagTreeData) : void
      {
         m_curPlayerTree = param1;
      }
      
      public function get selfPlayerTree() : MieMieYearRedBagTreeData
      {
         return m_selfPlayerTree;
      }
      
      public function set selfPlayerTree(param1:MieMieYearRedBagTreeData) : void
      {
         m_selfPlayerTree = param1;
      }
      
      public function openPanelQiandao() : void
      {
         var _loc1_:int = int(GameData.me.guideStep);
         if(!NewGuideDataControl.getInstance().getClosestGuideData(_loc1_))
         {
            openPanel(1,{"PARAM_SHOW_INDEX":2});
            return;
         }
      }
      
      public function openPanelExchange() : void
      {
         var _loc1_:int = int(GameData.me.guideStep);
         if(!NewGuideDataControl.getInstance().getClosestGuideData(_loc1_))
         {
            openPanel(1,{"PARAM_SHOW_INDEX":4});
            return;
         }
      }
      
      public function openPanelYangyang() : void
      {
         var _loc1_:int = int(GameData.me.guideStep);
         if(!NewGuideDataControl.getInstance().getClosestGuideData(_loc1_))
         {
            openPanel(1,{"PARAM_SHOW_INDEX":3});
            return;
         }
      }
   }
}

