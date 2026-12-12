package func.ThirteenHours
{
   import cfg.Global;
   import cookie.CacheData;
   import data.GameData;
   import event.GameEvent;
   import func.ZhouYuActivity.ZhouYuActivitySend;
   import func.specialReward.SpecialRewardControl;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   
   public class ThirteenHoursControl
   {
      
      private static var m_instance:ThirteenHoursControl;
      
      public var _see:Boolean = true;
      
      public var _isShow:Boolean = false;
      
      public var _curPage:int = 1;
      
      private var m_panel:ThirteenHoursPanel;
      
      private var m_discountPanel:ThirteenHoursDiscount;
      
      public var isStory:int;
      
      private var m_storyPanel:ThirteenHoursStoryPanel;
      
      private var m_fixClockPanel:ThirteenHoursFixPanel;
      
      private var m_exchangePanel:ThirteenHoursExchangePanel;
      
      public var m_num:int = 0;
      
      public var m_signCount:int = 0;
      
      public var m_signReward:int = 0;
      
      public var m_canSignTodayAct:int = 0;
      
      public var m_materialArr:Array;
      
      public var m_progressClock:int = 0;
      
      public var m_taskList:Array = [];
      
      public var m_clockList:Array = [];
      
      public var m_exchangeList:Array = [];
      
      public var taskCfgList:Object;
      
      private var g_exchangeArr:Array;
      
      private var g_arr:Array;
      
      public function ThirteenHoursControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initTaskCFG();
         initConfig();
         initAutumnHarvestFruit();
         Global.g_LocalEvents.addEventListener("NEW_CLOSE_PANEL",onClose);
      }
      
      public static function getInstance() : ThirteenHoursControl
      {
         if(!m_instance)
         {
            m_instance = new ThirteenHoursControl();
         }
         return m_instance;
      }
      
      public function onClose(param1:GameEvent) : void
      {
         this.closePanel();
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new ThirteenHoursPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         this._see = false;
         AutumnHarvestFruitSend.requestAutumnHarvestFruitExchData(1);
      }
      
      public function openPage4() : void
      {
         _curPage = 4;
         if(!m_panel)
         {
            m_panel = new ThirteenHoursPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         AutumnHarvestFruitSend.requestAutumnHarvestFruitExchData(1);
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         if(m_panel)
         {
            m_panel.upCurrent(_curPage);
         }
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:Array = [250,500,750,1000];
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            if(int(_loc2_[_loc3_]) <= this.m_progressClock)
            {
               _loc1_ += 1;
            }
            _loc3_++;
         }
         _loc1_ -= this.m_clockList.length;
         _loc4_ = this.m_canSignToday + _loc1_;
         SpecialRewardControl.getInstance().updateCount(119,_loc4_);
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function openDiscountPanel() : void
      {
         if(!m_discountPanel)
         {
            m_discountPanel = new ThirteenHoursDiscount();
            m_discountPanel.setResource("ThirteenHoursPanel","SJ_ThirteenHours_Discount","AUTUMN_HARVEST_FRUIT");
         }
         if(!m_discountPanel.isPopUp)
         {
            m_discountPanel.show();
         }
         ZhouYuActivitySend.requestSpecialMallData();
      }
      
      public function updateDiscountPanel() : void
      {
         if(m_discountPanel)
         {
            m_discountPanel.update();
         }
      }
      
      public function openStory() : void
      {
         if(CacheData.getInstance().getCache(" NEWSTORY_13HOURS") == 2 || this.isStory == 0)
         {
            this._see == false;
         }
         if(this._see == false)
         {
            this.openPanel();
            return;
         }
         if(!m_storyPanel)
         {
            m_storyPanel = new ThirteenHoursStoryPanel();
         }
         if(!m_storyPanel.isPopUp)
         {
            m_storyPanel.show();
         }
      }
      
      public function openFixPanel() : void
      {
         if(!m_fixClockPanel)
         {
            m_fixClockPanel = new ThirteenHoursFixPanel();
         }
         if(!m_fixClockPanel.isPopUp)
         {
            m_fixClockPanel.show();
         }
      }
      
      public function updateFixPanel() : void
      {
         if(m_fixClockPanel)
         {
            m_fixClockPanel.update();
         }
      }
      
      public function openThirteenHoursExchangePanel(param1:Object) : void
      {
         if(!m_exchangePanel)
         {
            m_exchangePanel = new ThirteenHoursExchangePanel();
         }
         m_exchangePanel.setData(param1);
         if(!m_exchangePanel.isPopUp)
         {
            m_exchangePanel.show();
         }
         m_exchangePanel.refresh();
      }
      
      public function closeThirteenHoursExchangePanel() : void
      {
         if(m_exchangePanel && m_exchangePanel.isPopUp)
         {
            m_exchangePanel.hide();
         }
      }
      
      private function initTaskCFG() : void
      {
         taskCfgList = Global.g_ResourcesManager.getResXMLObject("propAutumnHarvestFruitTask");
      }
      
      public function get m_canSignToday() : int
      {
         if(m_canSignTodayAct == 1)
         {
            return 1;
         }
         return 0;
      }
      
      public function getTaskCFG(param1:int) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         if(!taskCfgList)
         {
            initTaskCFG();
         }
         for each(_loc2_ in taskCfgList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["SN"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propAutumnHarvestFruitExchange");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
            }
         }
      }
      
      public function getExchangeDataById(param1:int) : Object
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
               _loc3_ = int(_loc2_["ExchangeId"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getExchangeDataLength() : int
      {
         if(!g_exchangeArr)
         {
            initConfig();
         }
         return g_exchangeArr.length;
      }
      
      public function getResNum(param1:int) : int
      {
         return GameData.g_goodsList.getCountByItemId(param1);
      }
      
      private function initAutumnHarvestFruit() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propAutumnHarvestFruit");
         g_arr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_arr.push(_loc2_);
            }
         }
      }
      
      public function getAutumnHarvestFruitDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_arr)
         {
            initAutumnHarvestFruit();
         }
         for each(var _loc2_:Object in g_arr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
   }
}

