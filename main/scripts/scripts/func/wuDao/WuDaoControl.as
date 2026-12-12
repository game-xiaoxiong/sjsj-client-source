package func.wuDao
{
   import cfg.Global;
   import event.GameEvent;
   import func.specialReward.SpecialRewardControl;
   
   public class WuDaoControl
   {
      
      private static var m_instance:WuDaoControl;
      
      private var m_panel:WuDaoPanel;
      
      private var m_exchangePanel:WuDaoCommit;
      
      public var m_materialNum:int;
      
      public var m_taskArr:Array = [];
      
      private var m_exchangeArr:Array;
      
      private var m_resArr:Array;
      
      private var _countAll:int = 0;
      
      private var taskCfgList:Object;
      
      private var g_exchangeArr:Array;
      
      public function WuDaoControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initTaskCFG();
         this.initConfig();
         Global.g_LocalEvents.addEventListener("CLOSE_PANEL",onClose);
      }
      
      public static function getInstance() : WuDaoControl
      {
         if(!m_instance)
         {
            m_instance = new WuDaoControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new WuDaoPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         WuDaoSend.requestAllData();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function onClose(param1:GameEvent) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function openExchangeWuDao(param1:int, param2:int, param3:Array, param4:Array, param5:int, param6:int) : void
      {
         if(!m_exchangePanel)
         {
            m_exchangePanel = new WuDaoCommit();
         }
         m_exchangePanel.setData(param1,param2,param3,param4,param5,param6);
         if(!m_exchangePanel.isPopUp)
         {
            m_exchangePanel.show();
         }
         m_exchangePanel.refresh();
      }
      
      public function getExchangeTimes(param1:int) : int
      {
         if(m_exchangeArr)
         {
            return m_exchangeArr[param1];
         }
         return 0;
      }
      
      public function receiveAllData(param1:int, param2:Array, param3:Array) : void
      {
         m_materialNum = param1;
         m_exchangeArr = param2;
         m_taskArr = param3;
         this.sortTask();
         this.update();
      }
      
      public function sortTask() : void
      {
         this.m_taskArr.sort(compareTask);
      }
      
      public function checkAllTaskComplete() : Boolean
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         if(this.m_taskArr && this.m_taskArr.length > 0)
         {
            _loc1_ = [];
            _loc2_ = 0;
            while(_loc2_ < this.m_taskArr.length)
            {
               _loc1_ = this.m_taskArr[_loc2_];
               if(_loc1_ && _loc1_.length > 2)
               {
                  if(_loc1_[2] != 1)
                  {
                     return false;
                  }
               }
               _loc2_++;
            }
         }
         return true;
      }
      
      private function compareTask(param1:Array, param2:Array) : int
      {
         var _loc6_:Object = null;
         var _loc3_:Object = null;
         var _loc5_:int = checkStarTaskStatus(param1);
         var _loc4_:int = checkStarTaskStatus(param2);
         if(_loc5_ == _loc4_)
         {
            _loc6_ = getTaskCFG(param1[0]);
            _loc3_ = getTaskCFG(param2[0]);
            return int(_loc3_["Quality"]) - int(_loc6_["Quality"]);
         }
         return _loc4_ - _loc5_;
      }
      
      public function checkStarTaskStatus(param1:Array) : int
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 1;
         if(_loc2_ != null)
         {
            _loc2_ = getTaskCFG(param1[0]);
            _loc3_ = int(_loc2_["Progress"]);
            _loc4_ = int(_loc2_["IsMust"]);
            if(param1[2] == 1)
            {
               _loc5_ = 0;
            }
            else if(param1[1] >= _loc3_)
            {
               _loc5_ = 2;
            }
         }
         return _loc5_;
      }
      
      public function updateWuDaoRedPoint() : void
      {
         var _loc1_:int = 0;
         _countAll = 0;
         var _loc2_:Array = this.m_taskArr;
         _loc1_ = 0;
         while(_loc1_ < _loc2_.length)
         {
            switch(this.checkRedPoint(_loc2_[_loc1_]) - 1)
            {
               case 0:
                  _countAll += 1;
            }
            _loc1_++;
         }
         SpecialRewardControl.getInstance().updateCount(113,_countAll);
      }
      
      public function checkRedPoint(param1:Array) : int
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param1[2] == 1)
         {
            _loc4_ = 2;
         }
         else
         {
            _loc2_ = this.getTaskCFG(param1[0]);
            if(_loc2_ != null)
            {
               _loc3_ = int(_loc2_["Progress"]);
               if(param1[1] >= _loc3_)
               {
                  _loc4_ = 1;
               }
               else
               {
                  _loc4_ = 0;
               }
            }
         }
         return _loc4_;
      }
      
      private function initTaskCFG() : void
      {
         taskCfgList = Global.g_ResourcesManager.getResXMLObject("propWuDaoTask");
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
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propWuDaoExch");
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
      
      public function getExchangeData(param1:int) : Object
      {
         if(!g_exchangeArr)
         {
            initConfig();
         }
         return g_exchangeArr[param1];
      }
      
      public function getExchangeDataLength() : int
      {
         if(!g_exchangeArr)
         {
            initConfig();
         }
         return g_exchangeArr.length;
      }
   }
}

