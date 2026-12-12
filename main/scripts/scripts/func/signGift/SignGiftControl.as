package func.signGift
{
   import cfg.Global;
   import control.mall.MallData;
   import func.ZhouYuActivity.ZhouYuActivitySend;
   import func.fireWork.FireWorkControl;
   import func.signGift.discount.CelebrationAlertPanel;
   import func.signGift.discount.CelebrationDiscountPanel;
   
   public class SignGiftControl
   {
      
      private static var m_instance:SignGiftControl;
      
      private var m_panel:SignGiftPanel;
      
      public var DAY_LIST:Array = [3,6,9,12];
      
      private var m_discountPanel:CelebrationDiscountPanel;
      
      private var m_discountAlertPanel:CelebrationAlertPanel;
      
      public var m_discount:int;
      
      public var m_cost:int;
      
      public var m_save:int;
      
      public var m_alertState:int;
      
      public var m_signDay:int;
      
      public var m_currentDay:int;
      
      public var m_signList:Array = [];
      
      public var m_totalList:Array = [];
      
      public var g_exchangeArr:Array;
      
      public var g_signGiftArr:Array;
      
      public function SignGiftControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         this.initSignGiftConfig();
      }
      
      public static function getInstance() : SignGiftControl
      {
         if(!m_instance)
         {
            m_instance = new SignGiftControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new SignGiftPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         SignGiftSend.requestAllData();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         if(m_panel)
         {
            m_panel.update();
         }
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            if(this.m_signDay >= DAY_LIST[_loc3_])
            {
               _loc2_ += 1;
            }
            _loc3_++;
         }
         _loc2_ -= this.m_totalList.length;
         _loc5_ = 0;
         while(_loc5_ < this.m_signList.length)
         {
            if(this.m_signList[_loc5_][1] == 1)
            {
               _loc1_ += 1;
            }
            _loc5_++;
         }
         _loc4_ = _loc2_ + _loc1_;
         FireWorkControl.getInstance()._count4 = _loc4_;
      }
      
      public function openDisCountPanel() : void
      {
         if(!m_discountPanel)
         {
            m_discountPanel = new CelebrationDiscountPanel();
         }
         if(!m_discountPanel.isPopUp)
         {
            m_discountPanel.show();
         }
         ZhouYuActivitySend.requestSpecialMallData();
      }
      
      public function updateDisCountPanel() : void
      {
         if(m_discountPanel)
         {
            m_discountPanel.update();
         }
      }
      
      public function openCelebrationAlertPanel(param1:MallData, param2:int) : void
      {
         if(!m_discountAlertPanel)
         {
            m_discountAlertPanel = new CelebrationAlertPanel();
         }
         m_discountAlertPanel.setData(param1,param2);
         if(!m_discountAlertPanel.isPopUp)
         {
            m_discountAlertPanel.show();
         }
      }
      
      public function updateCelebrationAlertPanel() : void
      {
         if(m_discountAlertPanel)
         {
            m_discountAlertPanel.update();
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propSignGift");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
            }
         }
      }
      
      public function getDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_exchangeArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_exchangeArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Day"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function initSignGiftConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propGiftShop");
         g_signGiftArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_signGiftArr.push(_loc2_);
            }
         }
      }
   }
}

