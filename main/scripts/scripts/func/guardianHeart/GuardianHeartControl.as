package func.guardianHeart
{
   import cfg.Global;
   import control.gp.GPControl;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import func.specialReward.SpecialRewardControl;
   import utils.CommonUtils;
   
   public class GuardianHeartControl
   {
      
      private static var m_instance:GuardianHeartControl;
      
      private var m_panel:GuardianHeartPanel;
      
      private var m_drawLotPanel:GuardianHeartDrawLotPanel;
      
      public var m_signReward:Array = [];
      
      public var m_signTotalReward:Array = [];
      
      public var m_onlineReward:Array = [];
      
      public var m_exchangeReward:Array = [];
      
      public var m_starTime:int;
      
      public var m_endTime:int;
      
      public var m_weekType:int = 1;
      
      public var m_signCountWeek:int;
      
      public var m_signCountTotal:int;
      
      public var m_signCountTotalOther:int;
      
      public var m_ifGetTitle:int;
      
      public var m_onlineMinTotal:int;
      
      public var m_onlineMinDay:int;
      
      public var m_lotteryState:int = 1;
      
      public var m_totalLotteryCount:int;
      
      public var m_cardReward:Array = [];
      
      public var m_cardRedPointVec:Array = [0,0,0,0,0];
      
      public var g_exchangeArr:Array;
      
      public var g_onlineArr:Array;
      
      public var g_lotteryArr:Array;
      
      public var g_cardArr:Array;
      
      public var _currentCardPage:int = 1;
      
      public function GuardianHeartControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         this.initOnlineConfig();
         this.initLotteryConfig();
         this.initCardConfig();
         Global.g_LocalEvents.addEventListener("StatusUpdate",onUpdateGpState);
      }
      
      public static function getInstance() : GuardianHeartControl
      {
         if(!m_instance)
         {
            m_instance = new GuardianHeartControl();
         }
         return m_instance;
      }
      
      private function onUpdateGpState(param1:MouseEvent) : void
      {
         this.updatePanel();
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new GuardianHeartPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         GuardianHeartSend.requestAllData();
         GuardianHeartSend.requestCardData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
         this.updateRedPoint();
      }
      
      public function openDrawLotPanel(param1:Array) : void
      {
         if(!m_drawLotPanel)
         {
            m_drawLotPanel = new GuardianHeartDrawLotPanel();
         }
         m_drawLotPanel.setData(param1);
         if(!m_drawLotPanel.isPopUp)
         {
            m_drawLotPanel.show();
         }
      }
      
      public function updateRedPoint() : void
      {
         var _loc9_:int = 0;
         var _loc7_:Object = null;
         var _loc10_:int = 0;
         var _loc5_:Object = null;
         var _loc11_:int = 0;
         var _loc14_:int = 0;
         var _loc8_:Array = null;
         var _loc23_:int = 0;
         var _loc15_:int = 0;
         var _loc17_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc21_:int = this.m_signCountWeek - this.m_signReward.length;
         var _loc22_:int = 0;
         _loc9_ = 1;
         while(_loc9_ <= 5)
         {
            _loc7_ = this.getSignRewardById(_loc9_ + 8);
            if(this.m_signCountTotal >= int(_loc7_["Day"]))
            {
               _loc22_ += 1;
            }
            _loc9_++;
         }
         _loc2_ = _loc21_ + _loc22_ - this.m_signTotalReward.length;
         var _loc19_:int = 0;
         _loc10_ = 1;
         while(_loc10_ <= 8)
         {
            _loc5_ = this.getOnlineDataById(_loc10_,1);
            if(this.m_onlineMinTotal >= int(_loc5_["Min"]))
            {
               _loc19_ += 1;
            }
            _loc10_++;
         }
         _loc1_ = _loc19_ - this.m_onlineReward.length;
         var _loc20_:int = 0;
         var _loc3_:Object = this.getExchangeData();
         var _loc13_:Array = String(_loc3_["ProArr"]).split(",");
         _loc11_ = 0;
         while(_loc11_ < 4)
         {
            if(this.m_totalLotteryCount >= int(_loc13_[_loc11_]))
            {
               _loc20_ += 1;
            }
            _loc11_++;
         }
         if(GPControl.getInstance().myGPData.vipStatus != 1)
         {
            _loc6_ = _loc20_ - this.m_exchangeReward.length;
         }
         else
         {
            _loc6_ = this.m_lotteryState + _loc20_ - this.m_exchangeReward.length;
         }
         var _loc12_:Array = this.m_cardReward;
         var _loc18_:Array = [0,0,0,0,0];
         _loc14_ = 0;
         while(_loc14_ < _loc12_.length)
         {
            if(_loc12_[_loc14_][1] != 0)
            {
               _loc8_ = _loc12_[_loc14_][4];
               _loc23_ = 0;
               _loc15_ = 0;
               while(_loc15_ < _loc8_.length)
               {
                  if(_loc8_[_loc15_] == 1)
                  {
                     _loc23_ += 1;
                  }
                  _loc15_++;
               }
               _loc18_[_loc14_] = _loc12_[_loc14_][1] + _loc12_[_loc14_][2] - _loc23_;
            }
            _loc14_++;
         }
         m_cardRedPointVec = _loc18_;
         _loc17_ = 0;
         while(_loc17_ < _loc18_.length)
         {
            _loc4_ += _loc18_[_loc17_];
            _loc17_++;
         }
         this.updateRedPointPanel(_loc2_,_loc1_,_loc6_,_loc4_);
         var _loc16_:int = _loc2_ + _loc1_ + _loc6_ + _loc4_;
         SpecialRewardControl.getInstance().updateCount(135,_loc16_);
      }
      
      public function updateRedPointPanel(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(m_panel)
         {
            m_panel.updateRedPoint(param1,param2,param3,param4);
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propFuliCenterSign");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
            }
         }
      }
      
      public function getDataById(param1:int, param2:int) : Object
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(!g_exchangeArr)
         {
            initConfig();
         }
         for each(var _loc3_:Object in g_exchangeArr)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_["Day"]);
               _loc5_ = int(_loc3_["Week"]);
               if(param1 == _loc4_ && param2 == _loc5_)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      public function getSignRewardById(param1:int) : Object
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(!g_exchangeArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_exchangeArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               _loc4_ = int(_loc2_["Week"]);
               if(param1 == _loc3_ && _loc4_ == 3)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function initOnlineConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propFuliCenterOnline");
         g_onlineArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_onlineArr.push(_loc2_);
            }
         }
      }
      
      public function getOnlineDataById(param1:int, param2:int) : Object
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(!g_onlineArr)
         {
            initOnlineConfig();
         }
         for each(var _loc3_:Object in g_onlineArr)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_["Id"]);
               _loc5_ = int(_loc3_["Week"]);
               if(param1 == _loc4_ && param2 == _loc5_)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      private function initLotteryConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propFuliCenterLottery");
         g_lotteryArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_lotteryArr.push(_loc2_);
            }
         }
      }
      
      public function getLotteryDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_lotteryArr)
         {
            initLotteryConfig();
         }
         for each(var _loc2_:Object in g_lotteryArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Sort"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getRatioDesc() : String
      {
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:PropBaseData = null;
         if(!g_lotteryArr)
         {
            initLotteryConfig();
         }
         var _loc1_:String = "";
         _loc2_ = 0;
         while(_loc2_ < g_lotteryArr.length)
         {
            _loc4_ = CommonUtils.readRewardArrFromXML(g_lotteryArr[_loc2_]["RewardList"]);
            _loc3_ = _loc4_[0];
            if(_loc3_ != null)
            {
               _loc1_ = _loc1_ + "<font color=\'#00FF00\'>" + (_loc2_ + 1) + ".</font>" + _loc3_.name + "*" + _loc3_.curHeapNum + ":<font color=\'#FFFF00\'> " + int(Number(g_lotteryArr[_loc2_]["Ratio"])) + "%</font>\n";
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getExchangeData() : Object
      {
         var _loc2_:int = 0;
         if(!g_lotteryArr)
         {
            initLotteryConfig();
         }
         for each(var _loc1_:Object in g_lotteryArr)
         {
            if(_loc1_ && !(_loc1_ is String))
            {
               _loc2_ = int(_loc1_["Id"]);
               if(_loc2_ == 1)
               {
                  return _loc1_;
               }
            }
         }
         return null;
      }
      
      private function initCardConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propWeekCardHall");
         g_cardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_cardArr.push(_loc2_);
            }
         }
      }
      
      public function getCardRewardByDay(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_cardArr)
         {
            initCardConfig();
         }
         for each(var _loc2_:Object in g_cardArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["ID"]);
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

