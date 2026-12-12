package newFunc.autumnHarvestFruit
{
   import cfg.Global;
   import data.GameData;
   import event.GameEvent;
   import func.specialReward.SpecialRewardControl;
   
   public class AutumnHarvestFruitControl
   {
      
      private static var m_instance:AutumnHarvestFruitControl;
      
      public static var m_type:int = 1;
      
      private var m_fruitCount:int;
      
      private var m_panel:AutumnHarvestFruitPanel;
      
      private var m_itemPanel:AutumnHarvestFruitTaskPanel;
      
      private var m_exchPanel:AutumnHarvestFruitExchPanel;
      
      private var m_ExchangeItemPanel:AutumnHarvestExchPanelItem;
      
      public var m_taskArr:Array = [];
      
      public var m_exchangeArr:Array;
      
      public var m_resArr:Array;
      
      public var m_day:int;
      
      private var taskCfgList:Object;
      
      private var g_exchangeArr:Array;
      
      public var num:int;
      
      public var progress:int;
      
      public var m_timesArr:Array;
      
      private var m_shenliubeiPanel:ShenliubeiActivityPanel;
      
      public function AutumnHarvestFruitControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initTaskCFG();
         initConfig();
         Global.g_LocalEvents.addEventListener("NEW_TASK",onAddTask);
         Global.g_LocalEvents.addEventListener("NEW_EXCHANGE",onAddExchange);
         Global.g_LocalEvents.addEventListener("ADD_EXCHANGENUM",onAddExchangeNum);
         Global.g_LocalEvents.addEventListener("NEW_CLOSE_PANEL",onClose);
      }
      
      public static function getInstance() : AutumnHarvestFruitControl
      {
         if(!m_instance)
         {
            m_instance = new AutumnHarvestFruitControl();
         }
         return m_instance;
      }
      
      public function onAddTask(param1:GameEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         AutumnHarvestFruitSend.requestAutumnHarvestFruitTaskReward(_loc2_);
      }
      
      private function onAddExchangeNum(param1:GameEvent) : void
      {
         m_fruitCount = param1.Parameter;
      }
      
      public function onAddExchange(param1:GameEvent) : void
      {
         var _loc3_:int = int(param1.Parameter);
         var _loc2_:int = m_fruitCount;
         AutumnHarvestFruitSend.requestAutumnHarvestFruitExch(_loc3_,_loc2_);
      }
      
      public function onClose(param1:GameEvent) : void
      {
         closePanel();
         closeItemPanel();
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new AutumnHarvestFruitPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         AutumnHarvestFruitSend.requestAutumnHarvestFruitExchData();
         AutumnHarvestFruitSend.requestAutumnHarvestFruitTaskData();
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
      
      public function openItemPanel() : void
      {
         if(!m_itemPanel)
         {
            m_itemPanel = new AutumnHarvestFruitTaskPanel();
         }
         if(!m_itemPanel.isPopUp)
         {
            m_itemPanel.show();
         }
      }
      
      public function updateItemPanel() : void
      {
         if(m_itemPanel)
         {
            m_itemPanel.update();
         }
      }
      
      public function closeItemPanel() : void
      {
         if(m_itemPanel && m_itemPanel.isPopUp)
         {
            m_itemPanel.hide();
         }
      }
      
      public function openExchPanel() : void
      {
         if(!m_exchPanel)
         {
            m_exchPanel = new AutumnHarvestFruitExchPanel();
         }
         if(!m_exchPanel.isPopUp)
         {
            m_exchPanel.show();
         }
      }
      
      public function updateExchPanel() : void
      {
         if(m_exchPanel)
         {
            m_exchPanel.update();
         }
      }
      
      public function closeExchPanel() : void
      {
         if(m_exchPanel && m_exchPanel.isPopUp)
         {
            m_exchPanel.hide();
         }
      }
      
      public function openFruitExchangeItemPanel(param1:int, param2:int, param3:Array, param4:Array, param5:int, param6:int) : void
      {
         if(!m_ExchangeItemPanel)
         {
            m_ExchangeItemPanel = new AutumnHarvestExchPanelItem();
         }
         m_ExchangeItemPanel.setData(param1,param2,param3,param4,param5,param6);
         if(!m_ExchangeItemPanel.isPopUp)
         {
            m_ExchangeItemPanel.show();
         }
         m_ExchangeItemPanel.refresh();
      }
      
      public function getExchangeTimes(param1:int) : int
      {
         if(m_resArr)
         {
            return m_resArr[param1];
         }
         return 0;
      }
      
      public function getResNum(param1:int) : int
      {
         if(!m_resArr)
         {
            return 0;
         }
         if(m_exchangeArr[param1])
         {
            return m_exchangeArr[param1];
         }
         return GameData.g_goodsList.getCountByItemId(param1);
      }
      
      public function showRedot(param1:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         if(m_taskArr)
         {
            _loc4_ = 0;
            while(_loc4_ < m_taskArr.length)
            {
               _loc3_ = getTaskCFG(m_taskArr[_loc4_][0]);
               _loc2_ = int(_loc3_["Progress"]);
               if(_loc3_["Day"] == param1)
               {
                  if(m_taskArr[_loc4_][2] == 0 && m_taskArr[_loc4_][1] >= _loc2_)
                  {
                     return true;
                  }
               }
               _loc4_++;
            }
         }
         return false;
      }
      
      public function updateFruitReadRedot() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:Array = m_taskArr;
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            switch(this.checkStarTaskStatus(_loc3_[_loc2_]) - 1)
            {
               case 0:
                  _loc1_ += 1;
            }
            _loc2_++;
         }
         SpecialRewardControl.getInstance().updateCount(105,_loc1_);
      }
      
      private function initTaskCFG() : void
      {
         taskCfgList = Global.g_ResourcesManager.getResXMLObject("propAutumnHarvestFruitTask");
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
      
      public function sortTask() : void
      {
         this.m_taskArr.sort(compareTask);
      }
      
      private function compareTask(param1:Array, param2:Array) : int
      {
         _xml1 = AutumnHarvestFruitControl.getInstance().getTaskCFG(param1[0]);
         _xml2 = AutumnHarvestFruitControl.getInstance().getTaskCFG(param2[0]);
         return int(_xml1["SN"]) - int(_xml2["SN"]);
      }
      
      public function checkStarTaskStatus(param1:Array) : int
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
            _loc2_ = AutumnHarvestFruitControl.getInstance().getTaskCFG(param1[0]);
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
         return _loc4_;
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
      
      public function openShenliubeiPanel() : void
      {
         if(!m_shenliubeiPanel)
         {
            m_shenliubeiPanel = new ShenliubeiActivityPanel();
         }
         if(!m_shenliubeiPanel.isPopUp)
         {
            m_shenliubeiPanel.show();
         }
         AutumnHarvestFruitSend.requestAutumnHarvestFruitExchData();
      }
      
      public function updateShenliubei() : void
      {
         if(m_shenliubeiPanel)
         {
            m_shenliubeiPanel.update();
         }
      }
      
      public function showShenliubeiPage(param1:int) : void
      {
         if(m_shenliubeiPanel)
         {
            m_shenliubeiPanel.showPage(param1);
         }
      }
   }
}

