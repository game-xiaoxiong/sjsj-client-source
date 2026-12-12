package func.secretShop.ui
{
   import animation.ITween;
   import control.MoneyControl;
   import control.TweenControl;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import func.secretShop.SecretShopControl;
   import func.secretShop.data.SecretShopConfigData;
   import func.secretShop.data.SecretShopData;
   import func.secretShop.data.ShopItem;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_itemType;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class SecretShopPanel extends CommonWindow implements ITween
   {
      
      private var m_exchangeItemVec:Vector.<SecretShopExchangeItem>;
      
      private var m_txtTickCount:TextField;
      
      private var m_txtTime:TextField;
      
      private var m_btnRefresh:SimpleButton;
      
      private var m_btnBuyYaohe:SimpleButton;
      
      private var m_treasureGridVec:Vector.<F_absGrid>;
      
      private var m_mcShadow:MovieClip;
      
      private var m_txtResVec:Vector.<TextField>;
      
      private var m_itemTypeVec:Vector.<F_itemType>;
      
      private var m_talkUI:SecretShopTalk;
      
      private var m_funcData:SecretShopData;
      
      public function SecretShopPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_exchangeItemVec = new Vector.<SecretShopExchangeItem>();
         m_treasureGridVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 12)
         {
            if(_loc1_ < 11)
            {
               m_treasureGridVec.push(new F_absGrid(_loc1_,m_mainView["fla_gridRare" + _loc1_]));
            }
            m_exchangeItemVec.push(new SecretShopExchangeItem(m_mainView["fla_mcItem" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_talkUI = new SecretShopTalk(m_mainView["fla_mcSay"],this);
         m_txtTickCount = m_mainView["fla_txtTickCount"];
         m_txtTime = m_mainView["fla_timeTxt"];
         m_txtTime.text = "";
         m_btnRefresh = m_mainView["fla_btnRefresh"];
         m_mcShadow = m_mainView["fla_mcGirlShadow"];
         m_btnBuyYaohe = m_mainView["fla_btnBuyYaohe"];
         m_btnBuyYaohe.addEventListener("click",onBuyYaohe);
         m_btnBuyYaohe.visible = false;
         m_mcShadow.visible = false;
         m_funcData = SecretShopControl.getInstance().funcData;
         m_btnRefresh.addEventListener("click",onRefreshClick);
         initTxtVec();
      }
      
      private function onBuyYaohe(param1:MouseEvent) : void
      {
      }
      
      public function justTalk(param1:String) : void
      {
         m_talkUI.justTalk(param1);
      }
      
      private function initTxtVec() : void
      {
         var _loc1_:int = 0;
         m_txtResVec = new Vector.<TextField>();
         m_itemTypeVec = new Vector.<F_itemType>();
         _loc1_ = 1;
         while(_loc1_ <= 11)
         {
            m_txtResVec.push(m_mainView["fla_mcResItem" + _loc1_]["fla_txtNum"]);
            m_itemTypeVec.push(new F_itemType(m_mainView["fla_mcResItem" + _loc1_]["fla_mcCoin"],true,true));
            if(_loc1_ > 2)
            {
               m_mainView["fla_mcResItem" + _loc1_].visible = false;
            }
            var _loc2_:Number = _loc1_ - 1;
            if(0 === _loc2_)
            {
               m_itemTypeVec[_loc1_ - 1].setType(83);
            }
            _loc1_++;
         }
      }
      
      private function updateTxtNum() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 11)
         {
            switch(_loc1_)
            {
               case 0:
                  m_txtResVec[_loc1_].text = StringUtil.cutStr(MoneyControl.getInstance().tael.toString(),20);
            }
            _loc1_++;
         }
      }
      
      private function onRefreshClick(param1:MouseEvent) : void
      {
         var _loc2_:* = null;
         if(m_funcData.isOpen == false)
         {
            PromptControl.getInstance().autoDestroyText("神秘商人已经走了");
            return;
         }
         if(m_funcData.freshTime >= 20)
         {
            openRefreshOut();
            return;
         }
         onRefresh();
      }
      
      private function openRefreshOut() : void
      {
         var _loc2_:String = "商品都刷完了，下次吧";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"系统提示",3);
         _loc1_.yesLabel = "确认";
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function onRefresh() : void
      {
         SecretShopControl.getInstance().requestRefresh();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SecretShopPanel";
         mainViewClass = "SecretShopPanel_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ShopItem = null;
         var _loc3_:int = 0;
         super.updateWhenMainDataChange();
         updateTxtNum();
         updateTickCount();
         if(m_funcData.isOpen)
         {
            m_btnRefresh.filters = [];
            m_mcShadow.visible = false;
            _loc2_ = 0;
            while(_loc2_ < m_funcData.shopItemArr.length)
            {
               _loc1_ = m_funcData.shopItemArr[_loc2_];
               m_exchangeItemVec[_loc2_].exchangeItemData = SecretShopConfigData.getInstance().getItem(_loc1_.configId);
               m_exchangeItemVec[_loc2_].visible = true;
               m_exchangeItemVec[_loc2_].updateItem();
               _loc2_++;
            }
         }
         else
         {
            m_btnRefresh.filters = ColorTool.FILTER_GREY_COLOR;
            m_mcShadow.visible = true;
            _loc3_ = 0;
            while(_loc3_ < m_exchangeItemVec.length)
            {
               m_exchangeItemVec[_loc3_].visible = false;
               _loc3_++;
            }
            m_txtTickCount.text = "------";
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         updateTxtNum();
         updateTickCount();
         if(m_funcData.isProtocal)
         {
            try
            {
               updateItems();
            }
            catch(error:Error)
            {
               PromptControl.getInstance().debugText("神秘商人报错，请截屏",1);
            }
         }
         var _loc1_:int = 0;
         var _loc2_:Dictionary = SecretShopConfigData.getInstance().treasureDic;
         for(var _loc3_ in _loc2_)
         {
            if(_loc1_ >= 10)
            {
               break;
            }
            m_treasureGridVec[_loc1_].addOrUpdateIcon(_loc2_[_loc3_].prop);
            _loc1_++;
         }
         TweenControl.getInstance().addTween(this);
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         TweenControl.getInstance().removeTween(this);
      }
      
      private function updateItems() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_exchangeItemVec.length)
         {
            m_exchangeItemVec[_loc1_].updateItem();
            _loc1_++;
         }
      }
      
      public function updateTickCount() : void
      {
         if(m_txtTickCount)
         {
            m_txtTickCount.text = SecretShopControl.getInstance().getTickCountStr();
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         if(m_exchangeItemVec)
         {
            _loc2_ = 0;
            while(_loc2_ < m_exchangeItemVec.length)
            {
               m_exchangeItemVec[_loc2_].updateIcon(param1);
               _loc2_++;
            }
         }
         updateTickCount();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

