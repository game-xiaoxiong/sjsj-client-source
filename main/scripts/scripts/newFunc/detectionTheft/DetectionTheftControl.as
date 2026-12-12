package newFunc.detectionTheft
{
   import func.sportGameThird.protocal.SportSend;
   
   public class DetectionTheftControl
   {
      
      private static var m_instance:DetectionTheftControl;
      
      public var curPanelTip:int;
      
      public var spyPositionArray:Array;
      
      public var spyTodayRankArray:Array;
      
      public var spyYesterdayRankArray:Array;
      
      public var spyArrayArray:Array;
      
      public var spyNationArray:Array;
      
      public var spyNationTotalNum:int;
      
      public var clueArray:Array;
      
      public var CDTime:int;
      
      public var clueContent:String;
      
      public var catchTimes:int;
      
      public var catchNum:int;
      
      public var catchCount:int;
      
      public var rewardArray:Array;
      
      public var meTodayRank:SpyRankData;
      
      public var meYesterdayRank:SpyRankData;
      
      public var setSypId:int;
      
      private var m_tipPanel:DetectionTheftTipPanel;
      
      public var position:int;
      
      private var m_catchPanel:DetectionTheftCatchPanel;
      
      private var m_cluePanel:DetectionTheftCluePanel;
      
      private var m_officerPanel:DetectionTheftOfficerPanel;
      
      private var m_rankingPanel:DetectionTheftRankingPanel;
      
      public function DetectionTheftControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : DetectionTheftControl
      {
         if(!m_instance)
         {
            m_instance = new DetectionTheftControl();
         }
         return m_instance;
      }
      
      public function opentipPanel() : void
      {
         if(!m_tipPanel)
         {
            m_tipPanel = new DetectionTheftTipPanel();
         }
         if(!m_tipPanel.isPopUp)
         {
            m_tipPanel.show();
         }
      }
      
      public function closeTipPanel() : void
      {
         if(m_tipPanel && m_tipPanel.isPopUp)
         {
            m_tipPanel.hide();
         }
      }
      
      public function openCatchPanel() : void
      {
         if(!m_catchPanel)
         {
            m_catchPanel = new DetectionTheftCatchPanel();
         }
         if(!m_catchPanel.isPopUp)
         {
            m_catchPanel.show();
            DetectionTheftSend.getSpyNationList(1);
         }
      }
      
      public function closeCatchPanel() : void
      {
         if(m_catchPanel && m_catchPanel.isPopUp)
         {
            m_catchPanel.hide();
         }
      }
      
      public function updateCatchPanel() : void
      {
         if(m_catchPanel && m_catchPanel.isPopUp)
         {
            m_catchPanel.update();
         }
      }
      
      public function openCluePanel() : void
      {
         if(!m_cluePanel)
         {
            m_cluePanel = new DetectionTheftCluePanel();
         }
         if(!m_cluePanel.isPopUp)
         {
            m_cluePanel.show();
            DetectionTheftSend.getSpyClueList();
         }
      }
      
      public function closeCluePanel() : void
      {
         if(m_cluePanel && m_cluePanel.isPopUp)
         {
            m_cluePanel.hide();
         }
      }
      
      public function updateCluePanel() : void
      {
         if(m_cluePanel && m_cluePanel.isPopUp)
         {
            m_cluePanel.update();
         }
      }
      
      public function openOfficerPanel() : void
      {
         if(!m_officerPanel)
         {
            m_officerPanel = new DetectionTheftOfficerPanel();
         }
         if(!m_officerPanel.isPopUp)
         {
            m_officerPanel.show();
            SportSend.getSpyPositionData();
         }
      }
      
      public function updateOfficerPanel() : void
      {
         if(m_officerPanel && m_officerPanel.isPopUp)
         {
            m_officerPanel.update();
         }
      }
      
      public function closeOfficerPanel() : void
      {
         if(m_officerPanel && m_officerPanel.isPopUp)
         {
            m_officerPanel.hide();
         }
      }
      
      public function openRankingPanel() : void
      {
         if(!m_rankingPanel)
         {
            m_rankingPanel = new DetectionTheftRankingPanel();
         }
         if(!m_rankingPanel.isPopUp)
         {
            m_rankingPanel.show();
            SportSend.getSpyRankData(1);
            SportSend.getSpyRankData(2);
         }
      }
      
      public function updateRankingPanel() : void
      {
         if(m_rankingPanel && m_rankingPanel.isPopUp)
         {
            m_rankingPanel.update();
         }
      }
      
      public function closeRankingPanel() : void
      {
         if(m_rankingPanel && m_rankingPanel.isPopUp)
         {
            m_rankingPanel.hide();
         }
      }
      
      public function showReward(param1:int) : Boolean
      {
         var _loc2_:int = getRewardId(catchNum);
         if(_loc2_ > param1)
         {
            if(rewardArray && rewardArray[param1])
            {
               return false;
            }
            return true;
         }
         return false;
      }
      
      public function showRedot() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            if(showReward(_loc1_))
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function getRewardId(param1:int) : int
      {
         if(param1 > 0)
         {
            if(param1 < 3)
            {
               return 1;
            }
            if(param1 < 5)
            {
               return 2;
            }
            if(param1 < 10)
            {
               return 3;
            }
            return 4;
         }
         return 0;
      }
      
      public function getNation(param1:int) : String
      {
         switch(param1 - 1)
         {
            case 0:
               return "魏国";
            case 1:
               return "蜀国";
            case 2:
               return "吴国";
            case 3:
               return "群雄";
            default:
               return "";
         }
      }
   }
}

