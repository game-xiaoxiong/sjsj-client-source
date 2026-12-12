package newFunc.auction
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   
   public class AuctionMainPanel extends CommonWindow
   {
      
      private var m_mcAction:MovieClip;
      
      private var m_vecChannelBtn:Vector.<F_button>;
      
      private var m_vecWorldBtn:Vector.<F_button>;
      
      private var m_vecCampBtn:Vector.<F_button>;
      
      private var m_channel:int = 0;
      
      private var m_btnIndex:int = 0;
      
      private var m_btnMyAcution:SimpleButton;
      
      private var m_btnAcutionRecord:SimpleButton;
      
      private var m_mcShareRed:MovieClip;
      
      private var m_mcAuctionShow:MovieClip;
      
      private var m_auctionListPanel:AuctionListPanelSub;
      
      private var m_shareListPanel:AuctionSharePanelSub;
      
      private var m_mcWorldBtn:MovieClip;
      
      private var m_mcCampBtn:MovieClip;
      
      private var m_mcTips:MovieClip;
      
      public function AuctionMainPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         _loc1_ = 0;
         super.abs_initChildrenName();
         m_mainView.y = 25;
         m_mainView.x = 90;
         m_mcAuctionShow = m_mainView["fla_mcAuctionShow"];
         m_mcAuctionShow.gotoAndStop(1);
         m_mcShareRed = m_mainView["fla_mcShareRed"];
         m_mcShareRed.mouseChildren = false;
         m_mcShareRed.mouseEnabled = false;
         m_mcShareRed.visible = false;
         m_btnMyAcution = m_mainView["fla_btnMyAcution"] as SimpleButton;
         m_btnAcutionRecord = m_mainView["fla_btnAuctionRecord"] as SimpleButton;
         m_btnMyAcution.addEventListener("click",clickMyAcution);
         m_btnAcutionRecord.addEventListener("click",clickAcutionRecord);
         m_vecChannelBtn = new Vector.<F_button>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            m_vecChannelBtn.push(new F_button(m_mainView["fla_btnChannel" + _loc1_]));
            m_vecChannelBtn[_loc1_ - 1].index = _loc1_;
            m_vecChannelBtn[_loc1_ - 1].addEventListener("click",OnBtnChannelClicked);
            _loc1_++;
         }
         m_mcWorldBtn = m_mainView["fla_mcWorldBtn"];
         m_mcCampBtn = m_mainView["fla_mcCampBtn"];
         m_mcWorldBtn.visible = false;
         m_mcCampBtn.visible = false;
         m_vecWorldBtn = new Vector.<F_button>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_vecWorldBtn.push(new F_button(m_mcWorldBtn["fla_btnWorld" + _loc1_]));
            m_vecWorldBtn[_loc1_].index = _loc1_;
            m_vecWorldBtn[_loc1_].addEventListener("click",OnBtnClicked);
            _loc1_++;
         }
         m_vecCampBtn = new Vector.<F_button>();
         _loc1_ = 0;
         while(_loc1_ < 1)
         {
            m_vecCampBtn.push(new F_button(m_mcCampBtn["fla_btnCamp" + _loc1_]));
            m_vecCampBtn[_loc1_].addEventListener("click",OnBtnClicked);
            _loc1_++;
         }
         m_mcTips = this.m_mainView["fla_mcAuctionList"]["fla_mcTips"];
         m_mcTips.visible = false;
         initAuctionList();
         initAuctionShareList();
         if(this.m_channel == 0)
         {
            this.m_channel = 1;
         }
         switchChannel(this.m_channel);
      }
      
      private function initAuctionList() : void
      {
         m_auctionListPanel = new AuctionListPanelSub(m_mainView["fla_mcAuctionList"]);
         m_auctionListPanel.visible = false;
      }
      
      private function initAuctionShareList() : void
      {
         m_shareListPanel = new AuctionSharePanelSub(m_mainView["fla_mcAuctionShare"]);
         m_shareListPanel.visible = false;
      }
      
      private function clickMyAcution(param1:MouseEvent) : void
      {
         AuctionControl.getInstance().openMyAuctionRecordPanel();
      }
      
      private function clickAcutionRecord(param1:MouseEvent) : void
      {
         AuctionControl.getInstance().openAuctionRecordPanel();
      }
      
      public function getTabIndex() : int
      {
         return m_tabIndex;
      }
      
      private function OnBtnClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_btnIndex != _loc2_.index)
         {
            switchBtn(_loc2_.index);
            showAuctionList();
         }
      }
      
      private function switchBtn(param1:int) : void
      {
         this.m_btnIndex = param1;
         if(this.m_channel == 1)
         {
            switchBtnStatus(this.m_vecCampBtn);
         }
         else
         {
            switchBtnStatus(this.m_vecWorldBtn);
         }
      }
      
      private function switchBtnStatus(param1:Vector.<F_button>) : void
      {
         for each(var _loc2_:F_button in param1)
         {
            _loc2_.selected = false;
         }
         if(this.m_btnIndex >= 0)
         {
            param1[this.m_btnIndex].selected = true;
         }
      }
      
      public function showShareRedot() : void
      {
         this.m_mcShareRed.visible = AuctionControl.getInstance().checkShareMoneyRedot();
      }
      
      public function updateStatus() : void
      {
         if(AuctionControl.getInstance().isCampAuction)
         {
            this.m_channel = 1;
         }
         else if(AuctionControl.getInstance().isWorldAuction)
         {
            this.m_channel = 2;
         }
         else if(AuctionControl.getInstance().checkShareMoneyRedot())
         {
            this.m_channel = 3;
         }
         if(this.m_mainView)
         {
            this.switchChannel(this.m_channel);
         }
      }
      
      private function OnBtnChannelClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_channel != _loc2_.index)
         {
            switchChannel(_loc2_.index);
         }
      }
      
      public function switchChannel(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecChannelBtn)
         {
            _loc2_.selected = false;
         }
         if(this.m_channel != param1)
         {
            this.m_channel = param1;
         }
         m_vecChannelBtn[this.m_channel - 1].selected = true;
         this.refreshView();
      }
      
      private function refreshView() : void
      {
         this.m_btnIndex = -1;
         switchBtnStatus(this.m_vecCampBtn);
         switchBtnStatus(this.m_vecWorldBtn);
         this.m_auctionListPanel.visible = false;
         this.m_shareListPanel.visible = false;
         this.m_mcAuctionShow.visible = false;
         this.m_mcWorldBtn.visible = false;
         this.m_mcCampBtn.visible = false;
         this.m_vecChannelBtn[1].y = this.m_vecChannelBtn[0].y + 3 + this.m_vecChannelBtn[0].height;
         switch(this.m_channel - 1)
         {
            case 0:
               this.m_mcAuctionShow.visible = true;
               this.m_mcAuctionShow.gotoAndStop(1);
               if(AuctionControl.getInstance().isCampAuction)
               {
                  this.m_mcCampBtn.visible = true;
                  this.m_vecChannelBtn[1].y = this.m_vecChannelBtn[0].y + m_vecCampBtn.length * 39 + this.m_vecChannelBtn[0].height + 6;
               }
               break;
            case 1:
               this.m_mcAuctionShow.visible = true;
               this.m_mcAuctionShow.gotoAndStop(2);
               if(AuctionControl.getInstance().isWorldAuction)
               {
                  this.m_mcWorldBtn.visible = true;
                  this.m_vecChannelBtn[1].y = this.m_vecChannelBtn[0].height + this.m_vecChannelBtn[0].y + 3;
                  this.m_mcWorldBtn.y = this.m_vecChannelBtn[1].height + this.m_vecChannelBtn[1].y + 2;
               }
               break;
            case 2:
               this.showAuctionShareList();
         }
      }
      
      private function showAuctionList() : void
      {
         this.m_mcAuctionShow.visible = false;
         this.m_auctionListPanel.visible = true;
         if(this.m_btnIndex == 0)
         {
            AuctionSend.requestAuctionGoodsList(this.m_channel);
         }
         else
         {
            this.refreshAuctionGoodsList();
         }
      }
      
      public function refreshAuctionGoodsList() : void
      {
         var _loc2_:int = 0;
         AuctionControl.getInstance().auctionType = this.m_channel;
         var _loc1_:Array = AuctionControl.getInstance().getAuctionGoodsList(this.m_btnIndex);
         _loc1_.sort(compare);
         m_auctionListPanel.visible = true;
         m_auctionListPanel.update(_loc1_);
         m_mcTips.visible = _loc1_.length == 0 && this.m_channel == 1;
      }
      
      private function compare(param1:AuctionData, param2:AuctionData) : int
      {
         var _loc4_:AuctionGoodsXmlData = AuctionControl.getInstance().auctionGoodsDic.getValue(param1.goodsId);
         var _loc3_:AuctionGoodsXmlData = AuctionControl.getInstance().auctionGoodsDic.getValue(param2.goodsId);
         if(_loc4_.oncePrice == _loc3_.oncePrice)
         {
            return param1.goodsId - param2.goodsId;
         }
         return _loc3_.oncePrice - _loc4_.oncePrice;
      }
      
      private function showAuctionShareList() : void
      {
         this.m_shareListPanel.visible = true;
         this.refreshAuctionShareList();
         AuctionSend.requestShareDataList();
      }
      
      public function refreshAuctionShareList() : void
      {
         this.m_shareListPanel.update();
         this.showShareRedot();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Auction_Res";
         mainViewClass = "Auction_Main_Panel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("AUCTION_PANEL_CLOSE"));
         super.hide();
         this.switchChannel(this.m_channel);
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

