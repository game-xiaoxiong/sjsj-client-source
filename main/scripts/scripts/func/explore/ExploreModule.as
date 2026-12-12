package func.explore
{
   import debuge.SoulSearchPanel;
   import func.explore.data.ExploreData;
   import func.explore.ui.ExplorePanel;
   import net.protocol.activity.explore.ExploreSend;
   
   public class ExploreModule
   {
      
      private static var g_instance:ExploreModule;
      
      private var m_panel:ExplorePanel;
      
      private var m_searchPanel:SoulSearchPanel;
      
      public function ExploreModule()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : ExploreModule
      {
         if(!g_instance)
         {
            g_instance = new ExploreModule();
         }
         return g_instance;
      }
      
      public function updateClueInfo(param1:String) : void
      {
      }
      
      public function openExplorePanel() : void
      {
         if(!m_panel)
         {
            m_panel = new ExplorePanel();
         }
         if(!m_panel.isPopUp)
         {
            this.m_panel.show();
         }
      }
      
      public function requestPutRight(param1:int) : void
      {
         ExploreSend.requestPutRight(param1);
      }
      
      public function requestNewAdvise() : void
      {
         ExploreSend.requestChangeHint();
      }
      
      public function requestExploreData() : void
      {
         ExploreSend.requestGetExploreData();
      }
      
      public function requestGoToExplore(param1:int) : void
      {
         ExploreSend.requestExplore(param1);
         this.changeSoul(param1);
      }
      
      public function requestAccelerate() : void
      {
         ExploreData.getInstance().clearNextExploreTime();
         this.m_panel.updateAllPage();
      }
      
      public function requestExchange(param1:int) : void
      {
         ExploreSend.requestGetExporeTaskReward(param1);
      }
      
      public function update() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateAllPage();
         }
      }
      
      public function openPanelByPage(param1:int) : void
      {
         m_panel.openToPage(param1);
      }
      
      public function openResultPage() : void
      {
         m_panel.openToPage(2);
      }
      
      public function refreshPage(param1:int) : void
      {
         m_panel.refresh(param1);
      }
      
      public function changeSoul(param1:int) : void
      {
         if(!m_searchPanel)
         {
            m_searchPanel = new SoulSearchPanel();
         }
         m_searchPanel.changeSoul(param1);
         m_searchPanel.show();
      }
      
      public function closeSoul() : void
      {
         if(m_searchPanel)
         {
            m_searchPanel.hide();
         }
      }
      
      public function receiveExploreResult(param1:int, param2:int, param3:Array, param4:String) : void
      {
         this.m_searchPanel.showResult(param1,param2,param3,param4);
      }
   }
}

