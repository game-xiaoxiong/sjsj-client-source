package func.StarImage
{
   import cfg.Global;
   import data.GameData;
   import func.driveYearBeast.DriveYearBeastSend;
   import net.protocol.starImage.Send;
   
   public class StarImageControl
   {
      
      private static var g_instance:StarImageControl;
      
      private static var CP_SOUL:Array = [10010,10013,10019,10021,10022,10023,10026,10027,10028,10029,10031,10032,10033,10038,10039,10040,10041,10045,10047,10052,10055,10064,10065,10066,10074,10075,10088,10102,10103,10126,10121,10152,10154];
      
      public var currStage:int = 0;
      
      public var starPoint:int = 0;
      
      public var bigRewardStatus:int = 0;
      
      public var taskRewardList:Array = [];
      
      public var starRewardList:Array = [];
      
      private var exchangeCfgList:Array = [];
      
      private var taskCfgList:Object;
      
      public var drinkStatus:int = 100;
      
      public var reset:int = 0;
      
      public var getSoul:int = 1;
      
      public var openWeekGift:Boolean = true;
      
      private var m_panel:MoZhenFuActivity;
      
      public function StarImageControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initExchangeCFG();
         initTaskCFG();
      }
      
      public static function getInstance() : StarImageControl
      {
         if(!g_instance)
         {
            g_instance = new StarImageControl();
         }
         return g_instance;
      }
      
      private function initExchangeCFG() : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         exchangeCfgList[0] = [];
         exchangeCfgList[1] = [];
         exchangeCfgList[2] = [];
         exchangeCfgList[3] = [];
         exchangeCfgList[4] = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propAchieveZhugeliangExchange");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["MainType"]);
               if(exchangeCfgList[_loc3_])
               {
                  exchangeCfgList[_loc3_].push(_loc2_);
               }
            }
         }
         sortList();
      }
      
      private function sortList() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         _loc2_ = 1;
         while(_loc2_ < exchangeCfgList.length)
         {
            _loc1_ = exchangeCfgList[_loc2_];
            if(_loc1_)
            {
               _loc1_.sort(compare);
            }
            _loc2_++;
         }
      }
      
      private function compare(param1:Object, param2:Object) : int
      {
         return int(param1["Sort"]) - int(param2["Sort"]);
      }
      
      private function initTaskCFG() : void
      {
         taskCfgList = Global.g_ResourcesManager.getResXMLObject("propAchieveZhugeliang");
      }
      
      public function getTaskCFG(param1:int) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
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
      
      public function openPanel(param1:int = 1) : void
      {
         if(!m_panel)
         {
            m_panel = new MoZhenFuActivity();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         Send.sendStarImageInfo();
         Send.sendGetDrinkInfo();
         DriveYearBeastSend.requestAllData();
      }
      
      private function checkIsCPSoul() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:int = int(GameData.me.soulID);
         _loc1_ = 0;
         while(_loc1_ < CP_SOUL.length)
         {
            if(_loc2_ == CP_SOUL[_loc1_])
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function updateDrinkPanel() : void
      {
         m_panel.updateDrinkPanel();
      }
      
      public function dirnkEffect() : void
      {
         if(checkOpenPanel())
         {
            m_panel.drinkEffect();
         }
      }
      
      public function updatePanel() : void
      {
         if(checkOpenPanel())
         {
            m_panel.Update();
         }
      }
      
      public function checkChannelOpen(param1:int) : Boolean
      {
         return this.currStage >= param1;
      }
      
      public function checkCanReset() : Boolean
      {
         return this.reset == 0;
      }
      
      public function checkAllStarRewardGot() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < starRewardList.length)
         {
            _loc1_ = starRewardList[_loc2_];
            if(_loc1_)
            {
               _loc3_ = 1;
               while(_loc3_ < _loc1_.length)
               {
                  if(_loc1_[_loc3_] == 0)
                  {
                     return false;
                  }
                  _loc3_++;
               }
            }
            _loc2_++;
         }
         return true;
      }
      
      public function checkShowReset() : Boolean
      {
         return this.bigRewardStatus == 1 && this.reset == 0;
      }
      
      public function checkShowBigReward() : Boolean
      {
         return this.bigRewardStatus == 0;
      }
      
      public function checkCanGetBigReward() : Boolean
      {
         return this.bigRewardStatus == 0 && (this.currStage > 4 || this.currStage == 4 && this.starPoint == 7);
      }
      
      public function checkCanExchangeBox() : Boolean
      {
         return (this.currStage > 4 || this.currStage == 4 && this.starPoint == 7) && this.bigRewardStatus == 1;
      }
      
      public function checkCompleteActive(param1:int) : Boolean
      {
         return this.currStage > param1 || this.currStage == param1 && this.starPoint == 7;
      }
      
      public function getExchangeList(param1:int) : Array
      {
         return this.exchangeCfgList[param1];
      }
      
      public function getExchangePoint(param1:*, param2:*) : Object
      {
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc3_:Array = this.getExchangeList(param1);
         if(_loc3_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc5_];
               if(int(_loc4_["Sort"]) == param2)
               {
                  return _loc4_;
               }
               _loc5_++;
            }
         }
         return _loc4_;
      }
      
      public function checkStarRewardStatus(param1:int, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:Array = this.starRewardList[param1 - 1];
         if(_loc3_ && _loc3_.length > 0)
         {
            if(_loc3_[param2 - 1] && _loc3_[param2 - 1] == 1)
            {
               _loc4_ = 1;
            }
            else if(checkStarPointStatus(param1,param2))
            {
               _loc4_ = 2;
            }
         }
         return _loc4_;
      }
      
      public function checkStarPointStatus(param1:int, param2:*) : Boolean
      {
         if(this.currStage > param1)
         {
            return true;
         }
         if(this.currStage == param1)
         {
            return this.starPoint >= param2;
         }
         return false;
      }
      
      public function sortTask() : void
      {
         this.taskRewardList.sort(compareTask);
      }
      
      private function compareTask(param1:Array, param2:Array) : int
      {
         var _loc6_:Object = null;
         var _loc3_:Object = null;
         var _loc5_:int = StarImageControl.getInstance().checkStarTaskStatus(param1);
         var _loc4_:int = StarImageControl.getInstance().checkStarTaskStatus(param2);
         if(_loc5_ == _loc4_)
         {
            _loc6_ = StarImageControl.getInstance().getTaskCFG(param1[0]);
            _loc3_ = StarImageControl.getInstance().getTaskCFG(param2[0]);
            return int(_loc6_["ExchangeId"]) - int(_loc3_["ExchangeId"]);
         }
         return _loc4_ - _loc5_;
      }
      
      public function checkStarTaskStatus(param1:Array) : int
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 1;
         if(param1[2] == 1)
         {
            _loc4_ = 0;
         }
         else
         {
            _loc2_ = StarImageControl.getInstance().getTaskCFG(param1[0]);
            _loc3_ = int(_loc2_["Progress"]);
            if(param1[1] >= _loc3_)
            {
               _loc4_ = 2;
            }
         }
         return _loc4_;
      }
      
      public function checkOpenPanel() : Boolean
      {
         if(m_panel && m_panel.isPopUp)
         {
            return true;
         }
         return false;
      }
   }
}

