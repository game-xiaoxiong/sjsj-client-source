package func.treasureCat
{
   import cfg.Global;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   
   public class TreasureCatControl
   {
      
      private static var m_instance:TreasureCatControl;
      
      private static var DISCOUNTLIST:Array = [51,201,501,1001,2001,3501,6001];
      
      private static var DISCOUNTRATE:Array = [95,90,85,80,75,70,65];
      
      private var m_panel:TreasureCatPanel;
      
      private var m_selectPanel:TreasureCatSelectPanel;
      
      public var m_costCurrentTurn:int = 0;
      
      public var m_resetStatus:int = 0;
      
      public var m_goodList:Array;
      
      public var m_cartGoodList:Array;
      
      public var ifSelectAll:Boolean;
      
      public var goodTotalNums:int = 0;
      
      public var originalTotalPrice:int = 0;
      
      public var totalPrice:int = 0;
      
      public var currentDiscount:int = 0;
      
      public var nextDiscount:int = 95;
      
      public var needAddGold:int = 51;
      
      public var exchangeData:Array;
      
      public function TreasureCatControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initCFG();
      }
      
      public static function getInstance() : TreasureCatControl
      {
         if(!m_instance)
         {
            m_instance = new TreasureCatControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new TreasureCatPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         TreasureCatSend.requestAllData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function clearPanel() : void
      {
         if(m_panel)
         {
            m_panel.clearSelect();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function ClearShop() : void
      {
      }
      
      public function selectCartGood(param1:int) : void
      {
         var _loc2_:Array = [];
         _loc2_.push(param1);
         selectGoodList = this.getUnique(_loc2_);
      }
      
      public function cancleSlectCartGood(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         _loc3_ = selectGoodList;
         if(_loc3_.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               if(_loc3_[_loc2_] == param1)
               {
                  _loc3_.splice(_loc2_,1);
               }
               _loc2_++;
            }
         }
      }
      
      public function getTotalPrice() : void
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:Object = null;
         var _loc3_:MallData = null;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < m_cartGoodList.length)
         {
            _loc4_ = int(m_cartGoodList[_loc7_][0]);
            _loc1_ = this.exchangeData[_loc4_ - 1];
            if(_loc1_ && m_cartGoodList[_loc7_][2])
            {
               _loc5_ = 0;
               _loc3_ = MallDataControl.getInstance().getMallDataByIndex(int(_loc1_["MallId"]));
               if(_loc3_ != null)
               {
                  _loc5_ = int(_loc3_.price);
               }
               _loc8_ += _loc5_ * int(m_cartGoodList[_loc7_][1]);
               _loc6_ += int(m_cartGoodList[_loc7_][1]);
            }
            _loc7_++;
         }
         var _loc10_:int = 0;
         _loc9_ = 0;
         while(_loc9_ < 7)
         {
            if(_loc8_ >= DISCOUNTLIST[_loc9_])
            {
               _loc2_ = _loc8_ * DISCOUNTRATE[_loc9_];
               _loc10_ = _loc2_ / 100;
               currentDiscount = DISCOUNTRATE[_loc9_];
               if(_loc9_ < 6)
               {
                  nextDiscount = DISCOUNTRATE[_loc9_ + 1];
                  needAddGold = DISCOUNTLIST[_loc9_ + 1] - _loc8_;
               }
               else
               {
                  nextDiscount = DISCOUNTRATE[6];
                  needAddGold = 0;
               }
            }
            _loc9_++;
         }
         originalTotalPrice = _loc8_;
         if(_loc8_ < DISCOUNTLIST[0])
         {
            _loc10_ = _loc8_;
            currentDiscount = 0;
            nextDiscount = 95;
            needAddGold = 51 - _loc8_;
         }
         trace("结算价格：" + _loc10_);
         totalPrice = _loc10_;
         goodTotalNums = _loc6_;
      }
      
      public function openSelectPanel() : void
      {
         if(!m_selectPanel)
         {
            m_selectPanel = new TreasureCatSelectPanel();
         }
         if(!m_selectPanel.isPopUp)
         {
            m_selectPanel.show();
         }
         m_selectPanel.update();
      }
      
      public function updateSelectPanel() : void
      {
         if(m_selectPanel)
         {
            m_selectPanel.update();
         }
      }
      
      public function closeSelectPanel() : void
      {
         if(m_selectPanel && m_selectPanel.isPopUp)
         {
            m_selectPanel.hide();
         }
      }
      
      private function initCFG() : void
      {
         var _loc2_:Object = null;
         this.exchangeData = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propTreasureCat");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               this.exchangeData.push(_loc2_);
            }
         }
      }
      
      private function getUnique(param1:Array) : Array
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = param1.slice(0);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc3_ + 1;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_] == _loc2_[_loc3_])
               {
                  _loc2_.splice(_loc4_,1);
               }
               else
               {
                  _loc4_++;
               }
            }
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

