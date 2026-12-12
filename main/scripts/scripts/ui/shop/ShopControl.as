package ui.shop
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.HintTextControl;
   import control.IShopControl;
   import control.mall.DiscountMallData;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import cookie.CacheData;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.vip.VipEvent;
   import event.LocalEvent;
   import flash.utils.Dictionary;
   import ui.commonComponent.CommonWindow;
   import utils.DateManage;
   
   public final class ShopControl implements IShopControl
   {
      
      private static var g_instance:ShopControl;
      
      private const SPECIAL_PROP_GP_MONTH:int = 1;
      
      private const SPECIAL_PROP_GP_SEASON:int = 2;
      
      private const SPECIAL_PROP_GP_HALFYEAR:int = 3;
      
      private const SPECIAL_PROP_GP_YEAR:int = 4;
      
      private const SPECIAL_PROP_ENERGY:int = 5;
      
      private const SPECIAL_PROP_TOKEN:int = 6;
      
      private const SPECIAL_PROP_WOOD:int = 7;
      
      private const SPECIAL_PROP_FOOD:int = 8;
      
      private const SPECIAL_PROP_ORBMENT_PACKAGE:int = 9;
      
      private const SPECIAL_PROP_ORBMENT_START:int = 11;
      
      private const SPECIAL_PROP_ORBMENT_END:int = 17;
      
      private const SPECIAL_PROP_WEAPONSOUL_PACKAGE:int = 18;
      
      protected var m_specialPropList:Dictionary;
      
      private var m_window:WindowShopBuy;
      
      private var m_windowGPDiscount:WindowGPDiscount;
      
      private var m_windowGPNotEnough:WindowGPNotEnough;
      
      private var m_windowBuyUse:WindowBuyUse;
      
      private var m_afterBuyCallback:Function;
      
      private var m_specialMallPanelArr:Array = [];
      
      public function ShopControl()
      {
         super();
         if(g_instance)
         {
            throw Error("error!!");
         }
         this.init();
      }
      
      public static function getInstance() : ShopControl
      {
         if(!g_instance)
         {
            g_instance = new ShopControl();
         }
         return g_instance;
      }
      
      public function get afterBuyCallback() : Function
      {
         return m_afterBuyCallback;
      }
      
      public function set afterBuyCallback(param1:Function) : void
      {
         m_afterBuyCallback = param1;
      }
      
      private function init() : void
      {
         this.m_window = new WindowShopBuy();
         initSpecialPropList();
      }
      
      public function openBuyWindow(param1:PropBaseData, param2:int, param3:int, param4:MallData = null, param5:Boolean = false, param6:int = -1, param7:int = 1) : void
      {
         if(!this.m_window.isPopUp)
         {
            m_window.show();
            this.m_window.move(306,182);
            if(param6 >= 0)
            {
               this.m_window.setLimitTimes(true,param6);
            }
            else
            {
               this.m_window.setLimitTimes(false);
            }
            this.m_window.updateBuyProp(param1,param2,param3,param4,param5,param7);
            this.m_window.setFocus(true);
         }
      }
      
      public function openBuyAndUseWindowByMallId(param1:int, param2:Boolean = false, param3:int = -1) : void
      {
         var _loc4_:MallData = null;
         var _loc5_:PropBaseData = null;
         if(!this.m_window.isPopUp)
         {
            m_window.showBuyAndUse();
            _loc4_ = MallDataControl.getInstance().getMallDataByIndex(param1);
            _loc5_ = _loc4_.prop;
            this.m_window.move(306,182);
            if(param3 >= 0)
            {
               this.m_window.setLimitTimes(true,param3);
            }
            else
            {
               this.m_window.setLimitTimes(false);
            }
            this.m_window.updateBuyProp(_loc5_,param1,0,_loc4_,param2);
            if(staticCFG.currentFightArea == 0)
            {
               this.m_window.setFocus(true);
            }
         }
      }
      
      public function openBuyAndUseWindow(param1:PropBaseData, param2:int, param3:int, param4:MallData = null, param5:Boolean = false, param6:int = -1) : void
      {
         if(!this.m_window.isPopUp)
         {
            m_window.showBuyAndUse();
            this.m_window.move(306,182);
            if(param6 >= 0)
            {
               this.m_window.setLimitTimes(true,param6);
            }
            else
            {
               this.m_window.setLimitTimes(false);
            }
            this.m_window.updateBuyProp(param1,param2,param3,param4,param5);
            if(staticCFG.currentFightArea == 0)
            {
               this.m_window.setFocus(true);
            }
         }
      }
      
      public function openBuyItemWindow(param1:int, param2:int) : void
      {
         var _loc3_:MallData = MallDataControl.getInstance().getMallDataByIdAndMoney(param1,param2);
         if(_loc3_.index == 65)
         {
            _loc3_.prop.maxHeapNum = 99 - GameData.me.token_num;
         }
         this.openBuyWindow(_loc3_.prop,0,0,_loc3_,true);
      }
      
      public function openBuyItemWindowByIndex(param1:int) : void
      {
         var _loc4_:DiscountMallData = null;
         var _loc5_:int = 0;
         var _loc2_:MallData = MallDataControl.getInstance().getMallDataByIndex(param1);
         if(param1 == 65)
         {
            _loc2_.prop.maxHeapNum = 99 - GameData.me.token_num;
         }
         var _loc3_:int = -1;
         if(_loc2_.specialParam[0] == 6)
         {
            _loc4_ = new DiscountMallData(_loc2_);
            _loc5_ = int(MallDataControl.getInstance().getSpecialBuyCnt(param1));
            _loc3_ = _loc4_.buyLimit - _loc5_;
         }
         this.openBuyWindow(_loc2_.prop,0,0,_loc2_,true,_loc3_);
      }
      
      public function closeBuyWindow() : void
      {
         if(this.m_window.isPopUp)
         {
            this.m_window.setFocus(false);
            this.m_window.hide();
         }
      }
      
      private function initSpecialPropList() : void
      {
         var _loc1_:int = 0;
         m_specialPropList = new Dictionary();
         _loc1_ = 12029;
         while(_loc1_ <= 12033)
         {
            m_specialPropList[_loc1_] = 5;
            _loc1_++;
         }
         _loc1_ = 12062;
         while(_loc1_ <= 12077)
         {
            m_specialPropList[_loc1_] = 9;
            _loc1_++;
         }
         _loc1_ = 12196;
         while(_loc1_ <= 12201)
         {
            m_specialPropList[_loc1_] = 18;
            _loc1_++;
         }
         m_specialPropList[18] = 1;
         m_specialPropList[19] = 2;
         m_specialPropList[20] = 3;
         m_specialPropList[21] = 4;
         m_specialPropList[6] = 6;
         m_specialPropList[7] = 7;
         m_specialPropList[9] = 8;
      }
      
      private function shouldOpenGPDiscount() : Boolean
      {
         var _loc1_:int = int(CacheData.getInstance().notOpenGPDiscount);
         if(DateManage.getInstance().checkPassedTime(_loc1_,0))
         {
            return true;
         }
         return false;
      }
      
      public function checkAndOpenBuyWindow(param1:MallData, param2:Boolean = true) : void
      {
         if(param2 && param1.linkToSpecial > 0 && shouldOpenGPDiscount())
         {
            this.openGPDiscountPanel(param1);
         }
         else if(param1.specialRule == 2 && !param1.checkCanBuy())
         {
            this.openGPNotEnough(param1);
         }
         else
         {
            this.realOpenBuyPanel(param1);
         }
      }
      
      private function openGPDiscountPanel(param1:MallData) : void
      {
         if(!m_windowGPDiscount)
         {
            m_windowGPDiscount = new WindowGPDiscount();
         }
         m_windowGPDiscount.setMallData(param1);
         m_windowGPDiscount.show();
      }
      
      private function openGPNotEnough(param1:MallData) : void
      {
         if(!m_windowGPNotEnough)
         {
            m_windowGPNotEnough = new WindowGPNotEnough();
         }
         m_windowGPNotEnough.setMallData(param1);
         m_windowGPNotEnough.show();
      }
      
      public function openBuyUse(param1:MallData, param2:int, param3:Function = null) : void
      {
         if(!m_windowBuyUse)
         {
            m_windowBuyUse = new WindowBuyUse();
         }
         m_windowBuyUse.show();
         this.m_windowBuyUse.move(415,166);
         m_windowBuyUse.updateData(param2,param1,param3);
      }
      
      private function realOpenBuyPanel(param1:MallData) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PropBaseData = param1.prop;
         if(_loc3_ is PropFitData && (_loc3_ as PropFitData).buyGroupLimit >= 1000)
         {
            _loc3_.maxHeapNum = staticCFG.count_OrbmentBag[(_loc3_ as PropFitData).buyGroupLimit];
            this.openBuyAndUseWindow(_loc3_,0,0,param1,true,staticCFG.count_OrbmentBag[(_loc3_ as PropFitData).buyGroupLimit]);
         }
         else if(_loc3_.itemId == 22050 || _loc3_.itemId == 18408 || _loc3_.autoUse == 2)
         {
            this.openBuyAndUseWindow(_loc3_,0,0,param1,true);
         }
         else if(!this.m_specialPropList[_loc3_.itemId])
         {
            this.openBuyWindow(_loc3_,0,0,param1,true);
         }
         else if(this.m_specialPropList[_loc3_.itemId] == 5)
         {
            _loc3_.maxHeapNum = staticCFG.count_EnergyBuy;
            this.openBuyWindow(_loc3_,0,0,param1,true,staticCFG.count_EnergyBuy);
         }
         else if(this.m_specialPropList[_loc3_.itemId] == 9)
         {
            this.openBuyAndUseWindow(_loc3_,0,0,param1,true);
         }
         else if(this.m_specialPropList[_loc3_.itemId] == 18)
         {
            this.openBuyAndUseWindow(_loc3_,0,0,param1,true);
         }
         else if(this.m_specialPropList[_loc3_.itemId] >= 1 && this.m_specialPropList[_loc3_.itemId] <= 4)
         {
            Global.g_LocalEvents.dispatchEvent(new VipEvent("CLICK_BUY",[this.m_specialPropList[_loc3_.itemId],param1.specialRule]));
         }
         else if(this.m_specialPropList[_loc3_.itemId] == 7)
         {
            _loc2_ = 999 - GameData.me.woodL;
            if(_loc2_ <= 0)
            {
               HintTextControl.getInstance().showMsgById(2601);
            }
            else
            {
               _loc3_.maxHeapNum = _loc2_;
               this.openBuyWindow(_loc3_,0,0,param1,true);
            }
         }
         else if(this.m_specialPropList[_loc3_.itemId] == 8)
         {
            _loc2_ = 999 - GameData.me.foodL;
            if(_loc2_ <= 0)
            {
               HintTextControl.getInstance().showMsgById(2601);
            }
            else
            {
               _loc3_.maxHeapNum = _loc2_;
               this.openBuyWindow(_loc3_,0,0,param1,true);
            }
         }
         else if(this.m_specialPropList[_loc3_.itemId] == 6)
         {
            _loc2_ = 99 - GameData.me.token_num;
            if(_loc2_ <= 0)
            {
               HintTextControl.getInstance().showMsgById(2601);
            }
            else
            {
               _loc3_.maxHeapNum = _loc2_;
               this.openBuyWindow(_loc3_,0,0,param1,true);
            }
         }
      }
      
      public function receiveBuySuccess() : void
      {
         if(m_afterBuyCallback != null)
         {
            m_afterBuyCallback();
            m_afterBuyCallback = null;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("updateGameMoney"));
      }
      
      public function pushSpecialMallPanel(param1:CommonWindow) : void
      {
         m_specialMallPanelArr.push(param1);
      }
      
      public function updateAllSpecialMall() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_specialMallPanelArr.length)
         {
            (m_specialMallPanelArr[_loc1_] as CommonWindow).readyToUpdateWhenMainData();
            _loc1_++;
         }
      }
   }
}

