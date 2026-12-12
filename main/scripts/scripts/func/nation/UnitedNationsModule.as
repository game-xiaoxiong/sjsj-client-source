package func.nation
{
   import flash.utils.Dictionary;
   import func.gradualOpen.GradualOpenModule;
   import func.kingdom.data.KingdomDataControl;
   import func.mission.MissionModule;
   import func.nation.build.UnitedNationsContributeInfo;
   import func.nation.build.UnitedNationsDonateInfo;
   import func.nation.hall.GoldenRankPanel;
   import func.nation.hall.NormalRankPanel;
   import func.nation.hall.OneGoldenRankInfo;
   import func.nation.hall.OneNormalRankInfo;
   import func.specialReward.SpecialRewardControl;
   import net.protocol.nation.Send;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class UnitedNationsModule
   {
      
      public static const REFRESH_ALL:int = 0;
      
      public static const PAGE_UNION:int = 102;
      
      public static const PAGE_BUILD:int = 2;
      
      public static const PAGE_REPUTATION:int = 3;
      
      public static const PAGE_HALL:int = 1;
      
      public static const PAGE_TALENT:int = 104;
      
      public static const PAGE_INFO:int = 101;
      
      public static const PAGE_INVEST:int = 103;
      
      public static const REFRESH_CONTRIBUTE:int = 6;
      
      public static const REFRESH_LOTTERY:int = 7;
      
      public static const REFRESH_DONATE:int = 8;
      
      public static const DEFAULT_PAGE:int = 2;
      
      public static const CONTRIBUTE_COUNT:int = 4;
      
      public static const DONATE_COUNT:int = 2;
      
      private static var g_instance:UnitedNationsModule;
      
      public static const COUNTRY_NAME:Array = ["","魏国","蜀国","吴国","群雄"];
      
      public var reputation:Array;
      
      public var priData:Dictionary;
      
      private var m_hasGetWeekReward:Boolean;
      
      public var population:Array;
      
      public var last_week_population:Array;
      
      public var repLevel:Object;
      
      public var level_up:Boolean;
      
      public var limit_buy:Dictionary;
      
      public var lotteryResult:int;
      
      private var m_isWaitting:Boolean;
      
      private var m_panel:UnitedNationsPanel;
      
      private var m_choosePanel:UnitedNationsChoose;
      
      private var m_LvUpPanel:UnitedNationsLevelUp;
      
      private var m_contributeVec:Vector.<UnitedNationsContributeInfo>;
      
      private var m_donateVec:Vector.<UnitedNationsDonateInfo>;
      
      private var m_restDonateCount:int = -1;
      
      private var m_restContributeCount:int = -1;
      
      private var m_completedContributeCount:int = 0;
      
      private var m_contributePage:int;
      
      private var m_donatePage:int;
      
      private var m_goldenRankPanel:GoldenRankPanel;
      
      private var m_normalRankPanel:NormalRankPanel;
      
      private var m_normalRankInfo:Vector.<OneNormalRankInfo>;
      
      private var m_goldenRankInfo:Vector.<OneGoldenRankInfo>;
      
      private var m_requestCoolDown:int;
      
      private var m_populationCoolDown:int;
      
      public function UnitedNationsModule()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initData();
      }
      
      public static function getInstance() : UnitedNationsModule
      {
         if(!g_instance)
         {
            g_instance = new UnitedNationsModule();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         var _loc1_:int = 0;
         m_panel = new UnitedNationsPanel();
         m_choosePanel = new UnitedNationsChoose();
         m_LvUpPanel = new UnitedNationsLevelUp();
         m_panel.index = 2;
         reputation = [];
         population = [];
         last_week_population = [];
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            reputation[_loc1_] = 0;
            population[_loc1_] = 0;
            last_week_population[_loc1_] = 0;
            _loc1_++;
         }
         priData = new Dictionary();
         priData[1] = 0;
         priData[2] = 0;
         priData[3] = 0;
         priData[4] = 0;
         limit_buy = new Dictionary();
      }
      
      public function getNationByIndex(param1:int) : int
      {
         var _loc2_:int = int(this.priData[1]);
         if(_loc2_ == 0)
         {
            return param1;
         }
         if(param1 == 1)
         {
            return _loc2_;
         }
         if(param1 > _loc2_)
         {
            return param1;
         }
         return param1 - 1;
      }
      
      public function getLimitTimesByIndex(param1:int) : int
      {
         if(limit_buy[param1] == null)
         {
            return 0;
         }
         return limit_buy[param1];
      }
      
      public function getLastWeekRank(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 1;
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            if(last_week_population[_loc2_] > last_week_population[param1])
            {
               _loc3_++;
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function getWeeklyRank(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 1;
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            if(population[_loc2_] > population[param1])
            {
               _loc3_++;
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function caculateLevel() : void
      {
         var _loc2_:int = int(priData[1]);
         var _loc1_:Object = UnitedNationsXMLData.getInstance().getLevelByExp(reputation[_loc2_]);
         level_up = false;
         if(repLevel)
         {
            if(_loc1_)
            {
               if(repLevel["nation"] == _loc2_)
               {
                  if(int(_loc1_["level"]) > int(repLevel["level"]))
                  {
                     level_up = true;
                  }
               }
            }
         }
         repLevel = _loc1_;
         repLevel["nation"] = _loc2_;
      }
      
      public function prepareToOpenPanel() : void
      {
         Send.requestPrivateInfo();
         m_isWaitting = true;
      }
      
      public function readyToOpenPanel() : void
      {
         if(m_isWaitting)
         {
            m_isWaitting = false;
            this.openPanel();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.hide();
         }
         this.m_contributePage = 0;
         this.m_donatePage = 0;
      }
      
      public function openPanel() : void
      {
         if(priData[1] == 0)
         {
            openChoosePanel(1);
         }
         else
         {
            openMainPanel();
         }
      }
      
      public function openMainPanel() : void
      {
         requestPopulationInfo();
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         else
         {
            m_panel.refresh();
         }
         if(level_up)
         {
            level_up = false;
            m_LvUpPanel.show();
         }
         MissionModule.getInstance().openOrCloseTaskList(false);
         GradualOpenModule.getInstance().setPreOpenVisible(false);
      }
      
      public function openChoosePanel(param1:int = 0) : void
      {
         if(param1 > 0)
         {
            UnitedNationsChoose.open_type = param1;
         }
         if(!m_choosePanel.isPopUp)
         {
            m_choosePanel.show();
         }
      }
      
      public function refresh(param1:int = 0) : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.refresh(param1);
            if(level_up)
            {
               level_up = false;
               m_LvUpPanel.show();
            }
         }
      }
      
      public function switchTab(param1:int, param2:int = 1) : void
      {
         var _loc3_:int = KingdomDataControl.getNationLimitLevel(param2,param1 % 100);
         if(KingdomDataControl.getInstance().getBuildingData(1).level >= _loc3_)
         {
            m_panel.fromWhere = param2;
            m_panel.index = param1;
            this.openPanel();
         }
         else
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("主城等级达到" + _loc3_ + "级后开放");
         }
      }
      
      public function setPriData(param1:int, param2:int) : void
      {
         if(this.priData[param1] != param2)
         {
            this.priData[param1] = param2;
            switch(param1 - 1)
            {
               case 0:
                  MissionModule.getInstance().setNationTaskNation(param2);
                  break;
               case 4:
                  this.refreshMissionIcon();
                  break;
               case 7:
                  this.resetRankReward();
                  break;
               case 9:
                  m_hasGetWeekReward = !DateManage.getInstance().checkPassedOneWeek(priData[10],1);
                  this.resetRankReward();
            }
         }
      }
      
      private function resetRankReward() : void
      {
         if(priData[8] <= 0)
         {
            SpecialRewardControl.getInstance().updateCount(1,0);
            return;
         }
         if(m_hasGetWeekReward)
         {
            SpecialRewardControl.getInstance().updateCount(1,0);
         }
         else
         {
            SpecialRewardControl.getInstance().updateCount(1,1);
         }
      }
      
      public function get hasGetWeekReward() : Boolean
      {
         return m_hasGetWeekReward;
      }
      
      public function receiveContributeVec(param1:Vector.<UnitedNationsContributeInfo>) : void
      {
         var _loc3_:UnitedNationsContributeInfo = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         this.m_contributeVec = param1;
         for each(_loc3_ in param1)
         {
            if(_loc3_.subTask.state == 0)
            {
               _loc4_++;
            }
            else
            {
               _loc2_++;
            }
         }
         m_restContributeCount = _loc4_;
         m_completedContributeCount = _loc2_;
         this.refreshMissionIcon();
         this.refresh(2);
      }
      
      private function refreshMissionIcon() : void
      {
         if(m_restContributeCount > 0)
         {
            MissionModule.getInstance().setNationTaskState(1,m_restContributeCount,m_completedContributeCount,this.priData[1]);
         }
         else if(this.priData[5] > 0 || this.restDonateCount > 0)
         {
            MissionModule.getInstance().setNationTaskState(1,m_restContributeCount,m_completedContributeCount,this.priData[1]);
         }
         else
         {
            MissionModule.getInstance().setNationTaskState(0,m_restContributeCount,m_completedContributeCount,this.priData[1]);
         }
      }
      
      public function get restDonateCount() : int
      {
         return this.m_restDonateCount;
      }
      
      public function get totalDonateCount() : int
      {
         if(this.m_donateVec)
         {
            return this.m_donateVec.length;
         }
         return 0;
      }
      
      public function get restContributeCount() : int
      {
         return this.m_restContributeCount;
      }
      
      public function get totalContributeCount() : int
      {
         if(this.m_contributeVec)
         {
            return this.m_contributeVec.length;
         }
         return 0;
      }
      
      public function getContributeInfoByIndex(param1:int) : UnitedNationsContributeInfo
      {
         if(!this.m_contributeVec || param1 > this.m_contributeVec.length || param1 <= 0)
         {
            return null;
         }
         return this.m_contributeVec[param1 - 1];
      }
      
      public function receiveDonateVec(param1:Vector.<UnitedNationsDonateInfo>) : void
      {
         var _loc2_:UnitedNationsDonateInfo = null;
         var _loc3_:int = 0;
         this.m_donateVec = param1;
         for each(_loc2_ in param1)
         {
            if(_loc2_.state == 0)
            {
               _loc3_++;
            }
         }
         this.m_restDonateCount = _loc3_;
         this.refreshMissionIcon();
         this.refresh(2);
      }
      
      public function getDonateByIndex(param1:int) : UnitedNationsDonateInfo
      {
         if(!this.m_donateVec || param1 > this.m_donateVec.length || param1 <= 0)
         {
            return null;
         }
         return this.m_donateVec[param1 - 1];
      }
      
      public function contributePageUp() : void
      {
         var _loc2_:int = this.m_contributeVec.length / 4;
         var _loc1_:int = this.m_contributePage + 1;
         if(_loc1_ > _loc2_)
         {
            _loc1_ = _loc2_;
         }
         if(_loc1_ != this.m_contributePage)
         {
            this.m_contributePage = _loc1_;
            this.refresh(6);
         }
      }
      
      public function contributePageDown() : void
      {
         var _loc1_:int = this.m_contributePage - 1;
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         if(_loc1_ != this.m_contributePage)
         {
            this.m_contributePage = _loc1_;
            this.refresh(6);
         }
      }
      
      public function get contributePage() : int
      {
         return this.m_contributePage;
      }
      
      public function get contributeMaxPage() : int
      {
         return (this.m_contributeVec.length - 1) / 4 + 1;
      }
      
      public function donatePageUp() : void
      {
         var _loc2_:int = this.m_donateVec.length / 2;
         var _loc1_:int = this.m_donatePage + 1;
         if(_loc1_ > _loc2_)
         {
            _loc1_ = _loc2_;
         }
         if(_loc1_ != this.m_donatePage)
         {
            this.m_donatePage = _loc1_;
            this.refresh(8);
         }
      }
      
      public function donatePageDown() : void
      {
         var _loc1_:int = this.m_donatePage - 1;
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         if(_loc1_ != this.m_donatePage)
         {
            this.m_donatePage = _loc1_;
            this.refresh(8);
         }
      }
      
      public function get donatePage() : int
      {
         return this.m_donatePage;
      }
      
      public function get donateMaxPage() : int
      {
         return (this.m_donateVec.length - 1) / 2 + 1;
      }
      
      public function openGoldenRankPanel() : void
      {
         if(!m_goldenRankPanel)
         {
            m_goldenRankPanel = new GoldenRankPanel();
         }
         m_goldenRankPanel.show();
         if(!this.m_goldenRankInfo)
         {
            Send.requestNationLastRankInfo();
         }
      }
      
      public function openNormalRankPanel() : void
      {
         if(!m_normalRankPanel)
         {
            m_normalRankPanel = new NormalRankPanel();
         }
         m_normalRankPanel.show();
         this.requestNationRankInfo();
      }
      
      public function requestNationRankInfo() : void
      {
         if(DateManage.getInstance().getTime().time / 1000 > m_requestCoolDown || DateManage.getInstance().getTime().time / 1000 < m_requestCoolDown - 10)
         {
            Send.requestNationRankInfo();
            m_requestCoolDown = DateManage.getInstance().getTime().time / 1000 + 10;
            trace("申请本国排行榜");
         }
      }
      
      public function requestPopulationInfo() : void
      {
         var _loc1_:int = DateManage.getInstance().getCheckedTime().time / 1000;
         if(_loc1_ > m_populationCoolDown + 300)
         {
            Send.requestTotalInfo();
            m_populationCoolDown = _loc1_;
            trace("申请国家繁荣度");
         }
      }
      
      public function receiveCurrentMax(param1:int) : void
      {
         if(this.priData[11] != param1)
         {
            this.priData[11] = param1;
            this.refresh(1);
         }
      }
      
      public function receiveNormalRankInfo(param1:Vector.<OneNormalRankInfo>) : void
      {
         this.m_normalRankInfo = param1;
         if(this.m_normalRankPanel && this.m_normalRankPanel.isPopUp)
         {
            this.m_normalRankPanel.refresh();
         }
      }
      
      public function getNormalRankInfoByIndex(param1:int) : OneNormalRankInfo
      {
         if(this.m_normalRankInfo && this.m_normalRankInfo.length >= param1)
         {
            return this.m_normalRankInfo[param1 - 1];
         }
         return null;
      }
      
      public function receiveGoldenRankInfo(param1:Vector.<OneGoldenRankInfo>) : void
      {
         this.m_goldenRankInfo = param1;
         if(this.m_goldenRankPanel && this.m_goldenRankPanel.isPopUp)
         {
            this.m_goldenRankPanel.refresh();
         }
      }
      
      public function receiveLastWeekInfo(param1:int, param2:int) : void
      {
         if(this.priData[12] != param1)
         {
            this.priData[12] = param1;
            this.refresh(1);
         }
      }
      
      public function getGoldenRankInfoByIndex(param1:int) : OneGoldenRankInfo
      {
         if(this.m_goldenRankInfo && this.m_goldenRankInfo.length >= param1)
         {
            return this.m_goldenRankInfo[param1 - 1];
         }
         return null;
      }
      
      public function getGoloryFromBarracks(param1:int) : void
      {
         var _loc2_:String = null;
         if(param1 > 0)
         {
            _loc2_ = "领取成功 " + UnitedNationsXMLData.getInstance().getGoloryDesc(param1,param1);
            PromptControl.getInstance().autoDestroyText(_loc2_);
         }
         this.refresh(104);
      }
   }
}

