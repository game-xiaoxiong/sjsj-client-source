package func.GeneralRanking
{
   import func.VeteranReturn.VeteranReturnSend;
   
   public class GeneralRankingControl
   {
      
      private static var m_instance:GeneralRankingControl;
      
      private var m_panel:GeneralRankingPanel;
      
      private var m_selectPanel:RankingSelectPanel;
      
      private var m_nowRank:Array;
      
      private var m_selectSoulId:int;
      
      public var m_selectTage:int = 0;
      
      public var m_page:int;
      
      private var m_twoPanel:GeneralTwoRankingPanel;
      
      public function GeneralRankingControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : GeneralRankingControl
      {
         if(m_instance == null)
         {
            m_instance = new GeneralRankingControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new GeneralRankingPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         GeneralRankingSend.requestRank();
      }
      
      public function update() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
      }
      
      public function updateAnswerRank(param1:Array, param2:int) : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.updateAnswerRank(param1,param2);
         }
      }
      
      public function openAnswerRank() : void
      {
         if(!m_panel)
         {
            m_panel = new GeneralRankingPanel();
         }
         this.m_panel.setChannel(5);
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
      
      public function updatePKRaceRank(param1:Array) : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.updatePKRaceRank(param1);
         }
      }
      
      public function openSelectPanel() : void
      {
         if(!m_selectPanel)
         {
            m_selectPanel = new RankingSelectPanel();
         }
         if(!m_selectPanel.isPopUp)
         {
            m_selectPanel.show();
         }
      }
      
      public function upSelectdate() : void
      {
         if(m_selectPanel && m_selectPanel.isPopUp)
         {
            m_selectPanel.refreshState();
         }
      }
      
      public function get nowRank() : Array
      {
         return m_nowRank;
      }
      
      public function set nowRank(param1:Array) : void
      {
         m_nowRank = param1;
      }
      
      public function checkRankingOpen(param1:int) : Boolean
      {
         if(param1 < 6)
         {
            return true;
         }
         return false;
      }
      
      public function get selectSoulId() : int
      {
         return m_selectSoulId;
      }
      
      public function set selectSoulId(param1:int) : void
      {
         m_selectSoulId = param1;
      }
      
      public function openTwoPanel() : void
      {
         if(!m_twoPanel)
         {
            m_twoPanel = new GeneralTwoRankingPanel();
         }
         if(!m_twoPanel.isPopUp)
         {
            m_twoPanel.show();
         }
         GeneralRankingSend.requestRank("VETERAN_RETURN");
         VeteranReturnSend.requestVeteranReturnDataValue();
      }
      
      public function upTwodate() : void
      {
         if(m_twoPanel && m_twoPanel.isPopUp)
         {
            m_twoPanel.update();
         }
      }
   }
}

