package newFunc.auction
{
   import cfg.Global;
   import func.specialReward.SpecialRewardControl;
   import ui.topButton.TopButtonControl;
   import utils.HashMap;
   
   public class AuctionControl
   {
      
      private static var m_instance:AuctionControl;
      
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
      
      private var m_panel:AuctionMainPanel;
      
      private var m_priceAlertPanel:PriceAlertPanel;
      
      private var m_myAuctionRecordPanel:MyAuctionRecordPanel;
      
      private var m_auctionRecordPanel:AuctionRecordPanel;
      
      public function AuctionControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initAuctionGoodsCfg();
      }
      
      public static function getInstance() : AuctionControl
      {
         if(!m_instance)
         {
            m_instance = new AuctionControl();
         }
         return m_instance;
      }
      
      private function initAuctionGoodsCfg() : void
      {
         var _loc3_:AuctionGoodsXmlData = null;
         var _loc2_:Object = null;
         this.auctionGoodsDic = new HashMap();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propAuctionGoods");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new AuctionGoodsXmlData();
               _loc3_.parseXML(_loc2_);
               auctionGoodsDic.put(_loc3_.id,_loc3_);
            }
         }
      }
      
      public function getAuctionData(param1:int) : AuctionData
      {
         return this.showAuctionGoodsList[param1];
      }
      
      public function openPanel() : void
      {
         if(!this.auctionGoodsDic)
         {
            initAuctionGoodsCfg();
         }
         if(!m_panel)
         {
            m_panel = new AuctionMainPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         AuctionSend.requestAuctionStatus();
         AuctionSend.requestShareDataList();
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function updateAuctionStatus() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateStatus();
         }
      }
      
      public function getAuctionGoods(param1:String) : AuctionData
      {
         var _loc2_:AuctionData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.auctionGoodsList.length)
         {
            _loc2_ = this.auctionGoodsList[_loc3_];
            if(_loc2_ && _loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc2_ = null;
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getAuctionGoodsList(param1:int = 0) : Array
      {
         var _loc2_:AuctionData = null;
         var _loc4_:AuctionGoodsXmlData = null;
         var _loc3_:int = 0;
         showAuctionGoodsList = [];
         if(param1 == 0)
         {
            showAuctionGoodsList = this.auctionGoodsList;
            return this.auctionGoodsList;
         }
         _loc3_ = 0;
         while(_loc3_ < this.auctionGoodsList.length)
         {
            _loc2_ = this.auctionGoodsList[_loc3_];
            _loc4_ = this.auctionGoodsDic.getValue(_loc2_.goodsId);
            if(_loc4_.sortType == param1)
            {
               showAuctionGoodsList.push(_loc2_);
            }
            _loc3_++;
         }
         return showAuctionGoodsList;
      }
      
      public function refreshGoodsList() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.refreshAuctionGoodsList();
         }
      }
      
      public function updateMyAuctionList() : void
      {
         if(m_myAuctionRecordPanel && m_myAuctionRecordPanel.isPopUp)
         {
            m_myAuctionRecordPanel.update();
         }
      }
      
      public function updateCampAuctionRecordList() : void
      {
         if(m_auctionRecordPanel && m_auctionRecordPanel.isPopUp)
         {
            m_auctionRecordPanel.update();
         }
      }
      
      public function updateShareList() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.refreshAuctionShareList();
         }
      }
      
      public function getShareData(param1:int) : ShareMoneyData
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.shareList.length)
         {
            if(this.shareList[_loc2_] && (this.shareList[_loc2_] as ShareMoneyData).adventureId == param1)
            {
               return this.shareList[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function openPriceAlert(param1:String, param2:int, param3:int) : void
      {
         if(!this.m_priceAlertPanel)
         {
            this.m_priceAlertPanel = new PriceAlertPanel();
         }
         this.m_priceAlertPanel.update(param1,param2,param3);
         if(this.m_priceAlertPanel && !this.m_priceAlertPanel.isPopUp)
         {
            this.m_priceAlertPanel.show();
         }
      }
      
      public function openMyAuctionRecordPanel() : void
      {
         if(!m_myAuctionRecordPanel)
         {
            m_myAuctionRecordPanel = new MyAuctionRecordPanel();
         }
         if(!m_myAuctionRecordPanel.isPopUp)
         {
            m_myAuctionRecordPanel.show();
         }
         AuctionSend.sendMyAuctionList();
      }
      
      public function closeMyAuctionRecordPanelPanel() : void
      {
         if(m_myAuctionRecordPanel && m_myAuctionRecordPanel.isPopUp)
         {
            m_myAuctionRecordPanel.hide();
         }
      }
      
      public function refreshMyAuctionRecord() : void
      {
         if(m_myAuctionRecordPanel && m_myAuctionRecordPanel.isPopUp)
         {
            AuctionSend.sendMyAuctionList();
         }
      }
      
      public function openAuctionRecordPanel() : void
      {
         if(!m_auctionRecordPanel)
         {
            m_auctionRecordPanel = new AuctionRecordPanel();
         }
         if(!m_auctionRecordPanel.isPopUp)
         {
            m_auctionRecordPanel.show();
         }
         AuctionSend.requestCampAuctionList();
      }
      
      public function closeAuctionRecordPanel() : void
      {
         if(m_auctionRecordPanel && m_auctionRecordPanel.isPopUp)
         {
            m_auctionRecordPanel.hide();
         }
      }
      
      public function showAuctionMainIcon() : void
      {
         var _loc1_:Boolean = checkShareMoneyRedot();
         if(this.isWorldAuction || this.isCampAuction || _loc1_)
         {
            TopButtonControl.getInstance().addDynamicBtn(79);
         }
         else
         {
            TopButtonControl.getInstance().removeDynamicButton(79);
         }
         if(_loc1_)
         {
            SpecialRewardControl.getInstance().updateCount(45,1);
         }
         else
         {
            SpecialRewardControl.getInstance().updateCount(45,0);
         }
      }
      
      public function checkShareMoneyRedot() : Boolean
      {
         var _loc1_:ShareMoneyData = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.shareList.length)
         {
            _loc1_ = this.shareList[_loc2_];
            if(_loc1_)
            {
               if(_loc1_.shareMoney > 0 && !_loc1_.hasShared)
               {
                  return true;
               }
            }
            _loc2_++;
         }
         return false;
      }
   }
}

