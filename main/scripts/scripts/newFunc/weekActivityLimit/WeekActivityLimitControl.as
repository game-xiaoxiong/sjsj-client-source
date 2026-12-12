package newFunc.weekActivityLimit
{
   import cfg.Global;
   import func.specialReward.SpecialRewardControl;
   import ui.topButton.TopButtonControl;
   
   public class WeekActivityLimitControl
   {
      
      private static var m_instance:WeekActivityLimitControl;
      
      private var m_panel:WeekActivityLimitPanel;
      
      private var m_exchangePanel:LimitBuyExchangePanel;
      
      public var m_challengePassArr:Array = [];
      
      public var m_challengeRewardArr:Array = [];
      
      public var m_challengeCountLimitArr:Array = [];
      
      public var m_signRewardArr:Array = [];
      
      public var m_signCurrentDayArr:Array = [];
      
      public var m_allLimitArr:Array = [];
      
      public var m_selfLimitArr:Array = [];
      
      public var m_challengeScore:int;
      
      public var m_signWeek:int;
      
      private var m_weekActivityLimitList:Array;
      
      private var passCfgList:Object;
      
      private var chargeCfgList:Object;
      
      public var m_point1:int = 0;
      
      public var m_point2:int = 0;
      
      public var m_point3:int = 0;
      
      private var currentDay:int;
      
      private var rewardTageList:Array = [100,400,800,1200,1600];
      
      public function WeekActivityLimitControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initCFG();
         this.initPassCFG();
         this.initChargeCFG();
      }
      
      public static function getInstance() : WeekActivityLimitControl
      {
         if(!m_instance)
         {
            m_instance = new WeekActivityLimitControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new WeekActivityLimitPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         WeekActivityLimitSend.requestAllData();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function openExchangePanel(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(!m_exchangePanel)
         {
            m_exchangePanel = new LimitBuyExchangePanel();
         }
         m_exchangePanel.setData(param1,param2,param3,param4);
         if(!m_exchangePanel.isPopUp)
         {
            m_exchangePanel.show();
         }
         m_exchangePanel.refresh();
      }
      
      public function updateExchangePanel() : void
      {
         if(m_exchangePanel)
         {
            m_exchangePanel.refresh();
         }
      }
      
      public function receiveData(param1:int, param2:int) : void
      {
         m_challengeScore = param1;
         m_signWeek = param2;
      }
      
      private function initCFG() : void
      {
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propWeekSign");
         if(!_loc3_)
         {
            throw new Error("propWeekSign 配置不存在");
         }
         m_weekActivityLimitList = [];
         for each(_loc1_ in _loc3_)
         {
            if(_loc1_ && !(_loc1_ is String))
            {
               _loc2_ = int(_loc1_["Index"]);
               m_weekActivityLimitList[_loc2_ - 1] = _loc1_;
            }
         }
      }
      
      public function getSignRewardById(param1:int) : Object
      {
         return m_weekActivityLimitList[param1 - 1];
      }
      
      private function initPassCFG() : void
      {
         passCfgList = Global.g_ResourcesManager.getResXMLObject("propWeekPassScrore");
      }
      
      public function getPassIdByType(param1:int) : Array
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:Array = [];
         for each(_loc2_ in passCfgList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["PassType"]);
               if(param1 == _loc3_)
               {
                  _loc4_.push(_loc2_);
               }
            }
         }
         return _loc4_;
      }
      
      public function getPassScoreByType(param1:int) : int
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         for each(_loc2_ in passCfgList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["PassType"]);
               _loc4_ = int(_loc2_["Score"]);
               if(param1 == _loc3_)
               {
                  return _loc4_;
               }
            }
         }
         return null;
      }
      
      private function initChargeCFG() : void
      {
         chargeCfgList = Global.g_ResourcesManager.getResXMLObject("propWeekActivityLimit");
      }
      
      public function getLimitNumsByItemId(param1:int) : Array
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         var _loc4_:Array = [];
         for each(_loc3_ in chargeCfgList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = int(_loc3_["ItemID"]);
               if(param1 == _loc2_)
               {
                  _loc4_.push(_loc3_);
               }
            }
         }
         return _loc4_;
      }
      
      public function updateWeekActivityLimitReadRedot() : void
      {
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc12_:int = 0;
         var _loc14_:int = 0;
         var _loc10_:int = 0;
         var _loc16_:int = 0;
         var _loc1_:int = 0;
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         var _loc5_:Array = [];
         _loc12_ = 0;
         while(_loc12_ < this.m_signCurrentDayArr.length)
         {
            _loc2_ = this.m_signCurrentDayArr[_loc12_];
            if(_loc2_[1] == 1)
            {
               _loc5_.push(_loc2_[0]);
            }
            _loc12_++;
         }
         var _loc3_:Array = [];
         _loc14_ = 0;
         while(_loc14_ < this.m_signRewardArr.length)
         {
            _loc3_ = this.m_signRewardArr[_loc14_];
            if(_loc3_[1] == 0)
            {
               if(_loc3_[0] == -1 && this.m_signWeek >= 4)
               {
                  _loc9_ += 1;
               }
               if(_loc3_[0] > 0)
               {
                  _loc10_ = 0;
                  while(_loc10_ < _loc5_.length)
                  {
                     if(_loc3_[0] == _loc5_[_loc10_])
                     {
                        _loc9_ += 1;
                     }
                     _loc10_++;
                  }
               }
            }
            _loc14_++;
         }
         var _loc13_:Array = [];
         var _loc15_:Array = [];
         _loc16_ = 0;
         while(_loc16_ < this.rewardTageList.length)
         {
            _loc1_ = int(this.rewardTageList[_loc16_]);
            if(this.m_challengeScore >= _loc1_)
            {
               _loc15_.push(_loc1_);
            }
            _loc16_++;
         }
         _loc7_ = int(_loc15_.length);
         if(this.m_challengeRewardArr.length)
         {
            _loc11_ = 0;
            while(_loc11_ < this.rewardTageList.length)
            {
               _loc8_ = int(this.rewardTageList[_loc11_]);
               if(this.m_challengeRewardArr[_loc8_] == 1)
               {
                  _loc7_ -= 1;
               }
               _loc11_++;
            }
         }
         m_point1 = _loc9_;
         m_point2 = _loc6_;
         m_point3 = _loc7_;
         _loc4_ = _loc9_ + _loc6_ + _loc7_;
         SpecialRewardControl.getInstance().updateCount(110,_loc4_);
         TopButtonControl.getInstance().showWeekActivityLimitRoundEffect(_loc4_ > 0);
      }
   }
}

