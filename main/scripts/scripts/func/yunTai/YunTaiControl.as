package func.yunTai
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import func.specialReward.SpecialRewardControl;
   import utils.CommonUtils;
   
   public class YunTaiControl
   {
      
      private static var m_instance:YunTaiControl;
      
      public var _firstOpen:int = 1;
      
      public var _firstOpen1:int = 1;
      
      private var m_panel:YunTaiPanel;
      
      public var lotteryResultList:Array = [];
      
      public var lotteryType:int;
      
      private var m_lottery:YunTaiLottery;
      
      private var m_lotteryFive:YunTaiLotteryFive;
      
      public var m_totalProCount:int;
      
      public var m_curProCount:int;
      
      public var m_totalLotteryCount:int;
      
      public var m_materialList:Array;
      
      public var m_lotteryRewardList:Array;
      
      public var m_proRewardList:Array;
      
      public var m_taskRewardList:Array;
      
      private var g_proArr:Array;
      
      private var g_taskArr:Array;
      
      private var g_lotteryArr:Array;
      
      private var g_lotteryBigRewardArr:Array;
      
      public var m_selectId:int = 0;
      
      public function YunTaiControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initPROCFG();
         this.initTaskCFG();
         this.initLotteryCFG();
         this.initLotteryBigRewardCFG();
      }
      
      public static function getInstance() : YunTaiControl
      {
         if(!m_instance)
         {
            m_instance = new YunTaiControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new YunTaiPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         YunTaiSend.requestAllData();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
         this.updateRedPoint();
      }
      
      public function updateRedPoint() : void
      {
         var _loc7_:int = 0;
         var _loc4_:Object = null;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:Object = null;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < 8)
         {
            _loc4_ = this.getProReward(_loc7_ + 1);
            _loc6_ = int(_loc4_["Cond"]);
            if(this.m_curProCount >= _loc6_)
            {
               _loc2_ += 1;
            }
            _loc7_++;
         }
         _loc2_ -= this.m_proRewardList.length;
         var _loc10_:Array = this.m_taskRewardList;
         if(_loc10_ != null)
         {
            _loc9_ = 0;
            while(_loc9_ < 3)
            {
               if(_loc10_[_loc9_])
               {
                  _loc3_ = this.getTask(_loc10_[_loc9_][0]);
                  if(_loc10_[_loc9_][2] == 0 && _loc10_[_loc9_][1] >= int(_loc3_["Progress"]))
                  {
                     _loc1_ += 1;
                  }
               }
               _loc9_++;
            }
         }
         if(m_panel)
         {
            m_panel.setTaskRedPoint(_loc1_);
         }
         var _loc11_:int = 0;
         if(this._firstOpen)
         {
            _loc5_ = 0;
            while(_loc5_ < m_materialList.length)
            {
               if(m_materialList[_loc5_][0] == 30734)
               {
                  if(m_materialList[_loc5_][1] >= 2 || m_materialList[_loc5_][1] >= 10)
                  {
                     _loc11_ = 1;
                  }
               }
               if(m_materialList[_loc5_][0] == 30735)
               {
                  if(m_materialList[_loc5_][1] >= 1 || m_materialList[_loc5_][1] >= 5)
                  {
                     _loc11_ = 1;
                  }
               }
               _loc5_++;
            }
            this._firstOpen = 0;
         }
         _loc8_ = _loc2_ + _loc1_ + _loc11_;
         SpecialRewardControl.getInstance().updateCount(138,_loc8_);
      }
      
      public function closePanel() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
      
      public function lotteryAnimation() : void
      {
         if(lotteryType == 1)
         {
            this.openLotteryPanel();
            lotteryType = 0;
         }
         if(lotteryType == 5)
         {
            this.openLotteryFivePanel();
            lotteryType = 0;
         }
      }
      
      public function openLotteryPanel() : void
      {
         if(!m_lottery)
         {
            m_lottery = new YunTaiLottery();
            m_lottery.setResource("YunTaiDianJiang","SJ_YunTai_Lottery");
         }
         if(!m_lottery.isPopUp)
         {
            m_lottery.show();
         }
         this.updateLotteryPanel();
      }
      
      public function updateLotteryPanel() : void
      {
         if(m_lottery)
         {
            m_lottery.setData(lotteryResultList);
         }
      }
      
      public function openLotteryFivePanel() : void
      {
         if(!m_lotteryFive)
         {
            m_lotteryFive = new YunTaiLotteryFive();
            m_lotteryFive.setResource("YunTaiDianJiang","SJ_YunTai_LotteryFive",5);
         }
         if(!m_lotteryFive.isPopUp)
         {
            m_lotteryFive.show();
         }
         this.updateLotteryFivePanel();
      }
      
      public function updateLotteryFivePanel() : void
      {
         if(m_lotteryFive)
         {
            m_lotteryFive.setData(lotteryResultList);
         }
      }
      
      private function initPROCFG() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propPlatformCommander");
         g_proArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_proArr.push(_loc2_);
            }
         }
      }
      
      public function getProReward(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_proArr)
         {
            initPROCFG();
         }
         for each(var _loc2_:Object in g_proArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Index"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function initTaskCFG() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propPlatformCommanderTask");
         g_taskArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_taskArr.push(_loc2_);
            }
         }
      }
      
      public function getTask(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_taskArr)
         {
            initTaskCFG();
         }
         for each(var _loc2_:Object in g_taskArr)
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
      
      private function initLotteryCFG() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propPlatformCommanderLottery");
         g_lotteryArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_lotteryArr.push(_loc2_);
            }
         }
      }
      
      public function getSortShowReward(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_lotteryArr)
         {
            initLotteryCFG();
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
            initLotteryCFG();
         }
         var _loc1_:String = "";
         _loc2_ = 0;
         while(_loc2_ < g_lotteryArr.length)
         {
            _loc4_ = CommonUtils.readRewardArrFromXML(g_lotteryArr[_loc2_]["RewardList"]);
            _loc3_ = _loc4_[0];
            if(_loc3_ != null)
            {
               _loc1_ = _loc1_ + "<font color=\'#00FF00\'>" + _loc2_ + ".</font>" + _loc3_.name + "*" + _loc3_.curHeapNum + ":<font color=\'#FFFF00\'> " + int(g_lotteryArr[_loc2_]["Ratio"]) / 100 + "%</font>\n";
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function initLotteryBigRewardCFG() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propPlatformCommanderLotteryBigReward");
         g_lotteryBigRewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_lotteryBigRewardArr.push(_loc2_);
            }
         }
      }
      
      public function getAllReward(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_lotteryBigRewardArr)
         {
            initLotteryBigRewardCFG();
         }
         for each(var _loc2_:Object in g_lotteryBigRewardArr)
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
      
      public function getAllRewardRatio(param1:int) : int
      {
         var _loc3_:int = 0;
         if(!g_lotteryBigRewardArr)
         {
            initLotteryBigRewardCFG();
         }
         for each(var _loc2_:Object in g_lotteryBigRewardArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return int(_loc2_["LotteryNum"]);
               }
            }
         }
         return 0;
      }
      
      public function setSelectId(param1:int) : void
      {
         m_selectId = param1;
         this.update();
      }
   }
}

