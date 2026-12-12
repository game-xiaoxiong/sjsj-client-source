package ui.masterApprentice
{
   import cfg.Global;
   import utils.HashMap;
   
   public class MasterApprenticeControl
   {
      
      private static var m_instance:MasterApprenticeControl;
      
      public var auctionType:int;
      
      public var isAuction:Boolean;
      
      public var isWorldAuction:Boolean;
      
      public var isCampAuction:Boolean;
      
      public var auctionGoodsList:Array = [];
      
      public var showAuctionGoodsList:Array = [];
      
      public var myAuctionList:Array = [];
      
      public var campAuctionRecordList:Array = [];
      
      public var shareList:Array = [];
      
      public var auctionGoodsDic:HashMap;
      
      public var isOnePrice:int;
      
      public var masterList:Array = [];
      
      public var apprecticeList:Array = [];
      
      public var identity:int;
      
      public var doAction:int;
      
      public var cdTime:int;
      
      public var declaration:String = "";
      
      public var isRelease:int;
      
      public var taskDic:HashMap;
      
      public var totalProgress:int;
      
      public var taskList:Array = [];
      
      public var getMasterReward:int;
      
      public var getApprenticeReward:int;
      
      public var getTitleReward:int;
      
      public var exchangeList:Array = [];
      
      public var exchangeData:Array;
      
      private var m_shopPanel:PrestigeShopPanel;
      
      private var m_apprenticePanel:ApprenticeListPanel;
      
      private var m_editPanel:EditRecalationPanel;
      
      private var m_masterPanel:MasterListPanel;
      
      private var m_applyPanel:ApplyListPanel;
      
      public function MasterApprenticeControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : MasterApprenticeControl
      {
         if(!m_instance)
         {
            m_instance = new MasterApprenticeControl();
         }
         return m_instance;
      }
      
      public function canDoMaster() : Boolean
      {
         return this.doAction == 1 || this.doAction == 3;
      }
      
      public function canDoApprentice() : Boolean
      {
         return this.doAction == 2 || this.doAction == 3;
      }
      
      public function canRemoveMasterApprentice(param1:int) : Boolean
      {
         var _loc2_:MasterApprenticeData = this.getDataById(param1);
         if(_loc2_)
         {
            return _loc2_.status == 0;
         }
         return false;
      }
      
      public function canForceRemoveMasterApprentice(param1:int) : Boolean
      {
         var _loc2_:MasterApprenticeData = this.getDataById(param1);
         if(_loc2_)
         {
            return _loc2_.status == 0 && _loc2_.removeCount >= 2;
         }
         return false;
      }
      
      public function getDataById(param1:int) : MasterApprenticeData
      {
         var _loc2_:MasterApprenticeData = null;
         var _loc3_:int = 0;
         if(this.identity == 2)
         {
            _loc3_ = 0;
            while(_loc3_ < this.apprecticeList.length)
            {
               _loc2_ = this.apprecticeList[_loc3_];
               if(_loc2_.id == param1)
               {
                  break;
               }
               _loc2_ = null;
               _loc3_++;
            }
         }
         else if(this.identity == 1)
         {
            _loc2_ = this.masterList[0];
         }
         return _loc2_;
      }
      
      public function getFinishAprenticeCount() : int
      {
         var _loc1_:MasterApprenticeData = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.apprecticeList.length)
         {
            _loc1_ = this.apprecticeList[_loc3_];
            if(_loc1_.status == 1)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function openShopPanel() : void
      {
         if(!this.exchangeData)
         {
            initExchangeCfg();
         }
         if(!m_shopPanel)
         {
            m_shopPanel = new PrestigeShopPanel();
         }
         if(!m_shopPanel.isPopUp)
         {
            m_shopPanel.show();
         }
         MasterApprenticeSend.requestGetExchangeList();
      }
      
      public function updateExchangeList() : void
      {
         if(this.m_shopPanel && this.m_shopPanel.isPopUp)
         {
            this.m_shopPanel.update();
         }
      }
      
      public function openApprenticePanel() : void
      {
         if(!m_apprenticePanel)
         {
            m_apprenticePanel = new ApprenticeListPanel();
         }
         if(!m_apprenticePanel.isPopUp)
         {
            m_apprenticePanel.show();
         }
         MasterApprenticeSend.requestGetDeclaration();
         if(this.doAction == 1 || this.doAction == 3)
         {
            MasterApprenticeSend.requestGetApprenticeList();
         }
      }
      
      public function updateDeclarationInfo() : void
      {
         if(this.m_apprenticePanel && this.m_apprenticePanel.isPopUp)
         {
            this.m_apprenticePanel.updateDeclarationInfo();
         }
      }
      
      public function updateApprenticeList(param1:Array) : void
      {
         if(this.m_apprenticePanel && this.m_apprenticePanel.isPopUp)
         {
            this.m_apprenticePanel.updateApprenticeList(param1);
         }
      }
      
      public function openEditPanel() : void
      {
         if(!m_editPanel)
         {
            m_editPanel = new EditRecalationPanel();
         }
         if(!m_editPanel.isPopUp)
         {
            m_editPanel.show();
         }
      }
      
      public function closeEditPanel() : void
      {
         if(m_editPanel && m_editPanel.isPopUp)
         {
            m_editPanel.hide();
         }
      }
      
      public function openMasterPanel() : void
      {
         if(!m_masterPanel)
         {
            m_masterPanel = new MasterListPanel();
         }
         if(!m_masterPanel.isPopUp)
         {
            m_masterPanel.show();
         }
         if(this.doAction == 2 || this.doAction == 3)
         {
            MasterApprenticeSend.requestGetMasterList();
         }
      }
      
      public function updateMasterList(param1:Array) : void
      {
         if(this.m_masterPanel && this.m_masterPanel.isPopUp)
         {
            this.m_masterPanel.updateList(param1);
         }
      }
      
      public function openApplyPanel() : void
      {
         if(!m_applyPanel)
         {
            m_applyPanel = new ApplyListPanel();
         }
         if(!m_applyPanel.isPopUp)
         {
            m_applyPanel.show();
         }
         MasterApprenticeSend.requestGetApplyList();
      }
      
      public function updateApplyList(param1:Array) : void
      {
         if(this.m_applyPanel && this.m_applyPanel.isPopUp)
         {
            this.m_applyPanel.updateApplyList(param1);
         }
      }
      
      public function getMasterData() : MasterApprenticeData
      {
         if(this.masterList && this.masterList.length > 0)
         {
            return this.masterList[0];
         }
         return null;
      }
      
      private function initExchangeCfg() : void
      {
         var _loc2_:Object = null;
         this.exchangeData = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propPrestigeExch");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               if(int(_loc2_["Valid"]) == 1)
               {
                  this.exchangeData.push(_loc2_);
               }
            }
         }
      }
      
      public function initTaskCfg() : void
      {
         var _loc2_:Object = null;
         var _loc1_:Object = null;
         if(!this.taskDic)
         {
            this.taskDic = new HashMap();
            _loc1_ = Global.g_ResourcesManager.getResXMLObject("propStudentTask");
            for each(_loc2_ in _loc1_)
            {
               if(_loc2_ && !(_loc2_ is String))
               {
                  this.taskDic.put(int(_loc2_["SN"]),_loc2_);
               }
            }
         }
      }
   }
}

