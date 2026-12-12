package func.expedTreeman
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import cookie.CacheData;
   import data.GameData;
   import data.propData.PropBaseData;
   import func.expedTreeman.exchange.ExpedTreemanExchangeData;
   import func.expedTreeman.exchange.ExpedTreemanExhangeView;
   import func.expedTreeman.protocal.ExpedTreeCallback;
   import func.expedTreeman.protocal.ExpedTreeSend;
   import func.expedTreeman.task.ExpedTreeTaskData;
   import func.expedTreeman.task.ExpedTreemanMainView;
   import func.kingdom.KingdomStoryControl;
   import func.secretShop.SecretShopControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonExchangeItemData;
   import ui.mainUI.activityTip.ActivityTipHintControl;
   import utils.CommonUtils;
   
   public class ExpedTreemanControl
   {
      
      private static var g_instance:ExpedTreemanControl;
      
      private var m_taskList:Array;
      
      private var m_exchangeList:Array;
      
      private var m_itemCount:int;
      
      private var m_exchangeInfo:Array = [];
      
      private var m_showStatusArr:Array = [-1,-1,-1,-1,-1,-1,-1,-1];
      
      private var m_currentCond:int;
      
      private var m_rewardTaskData:ExpedTreeTaskData;
      
      private var m_panelMainView:ExpedTreemanMainView;
      
      private var m_panelExchange:ExpedTreemanExhangeView;
      
      public function ExpedTreemanControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("单例");
         }
         absInitData();
         absInitProtocal();
      }
      
      public static function getInatance() : ExpedTreemanControl
      {
         if(!g_instance)
         {
            g_instance = new ExpedTreemanControl();
         }
         return g_instance;
      }
      
      public function showStory(param1:int) : void
      {
         var _loc2_:ExpedTreeTaskData = this.getTaskDataByIndex(param1);
         if(!_loc2_ || _loc2_.storyId <= 0)
         {
            return;
         }
         if(!_loc2_.shouldShow || _loc2_.subTask.state == 1)
         {
            return;
         }
         var _loc3_:int = int(CacheData.getInstance().getCache("EXPED_TREE_TASK_ANNIVERSARY2"));
         if(_loc3_ >= param1)
         {
            return;
         }
         CacheData.getInstance().setCache("EXPED_TREE_TASK_ANNIVERSARY2",param1);
         KingdomStoryControl.getInstance().showDialog(_loc2_.storyId);
      }
      
      private function initTaskConfig() : void
      {
         var _loc3_:ExpedTreeTaskData = null;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propExpedTreeTask");
         if(!_loc1_)
         {
            throw Error("ExpedTreeTask 配置不存在");
         }
         m_taskList = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(!(_loc2_ is String))
            {
               _loc3_ = new ExpedTreeTaskData(_loc2_);
               m_taskList[_loc3_.index] = _loc3_;
            }
         }
      }
      
      public function getTaskDataByIndex(param1:int) : ExpedTreeTaskData
      {
         if(!m_taskList)
         {
            initTaskConfig();
         }
         return m_taskList[param1];
      }
      
      private function initExchangeConfig() : void
      {
         var _loc3_:ExpedTreemanExchangeData = null;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propExpedTreeExch");
         if(!_loc1_)
         {
            throw Error("ExpedTreeExch 配置不存在");
         }
         m_exchangeList = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(!(_loc2_ is String))
            {
               _loc3_ = new ExpedTreemanExchangeData(_loc2_);
               m_exchangeList.push(_loc3_);
            }
         }
         m_exchangeList.sortOn("id",16);
      }
      
      public function getLength() : int
      {
         return m_exchangeList.length;
      }
      
      public function getExchangeDataByIndex(param1:int) : ExpedTreemanExchangeData
      {
         return m_exchangeList[param1];
      }
      
      private function absInitData() : void
      {
         var checkOpen:* = function():Boolean
         {
            return AdventureMapContorl.getInstance().checkActivityOpen(217202);
         };
         initTaskConfig();
         initExchangeConfig();
         ActivityTipHintControl.getInstance().pushActivityItem(0,"征战树妖已开启",checkOpen,openPanelMainView);
      }
      
      private function absInitProtocal() : void
      {
         this.calculateStatus();
         ExpedTreeCallback.initRegesters();
         ExpedTreeSend.requestAllData();
      }
      
      public function receiveExchangeInfo(param1:int, param2:Array) : void
      {
         m_itemCount = param1;
         m_exchangeInfo = param2;
         this.updatePanelExchange();
      }
      
      public function get itemCount() : int
      {
         return m_itemCount;
      }
      
      public function get exchangeInfo() : Array
      {
         return m_exchangeInfo;
      }
      
      public function checkCanExchange(param1:int) : Boolean
      {
         return m_itemCount >= param1;
      }
      
      public function checkExchanged(param1:CommonExchangeItemData) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         return param1.isOnce && int(m_exchangeInfo[param1.id]) > 0;
      }
      
      public function analog() : void
      {
         for each(var _loc1_:ExpedTreeTaskData in m_taskList)
         {
            _loc1_.subTask.state = Math.random() * 2;
            _loc1_.rewardStatus = Math.random() * 2;
         }
         this.calculateStatus();
      }
      
      public function calculateStatus(param1:Boolean = true) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ExpedTreeTaskData = null;
         m_currentCond = 0;
         _loc3_ = 1;
         while(_loc3_ <= 7)
         {
            _loc2_ = this.getTaskDataByIndex(_loc3_);
            if(_loc3_ == 7 && _loc2_.subTask.state == 1)
            {
               m_currentCond = 8;
            }
            if(!_loc2_.shouldShow)
            {
               m_showStatusArr[_loc3_] = -1;
            }
            else if(_loc2_.subTask.state == 1)
            {
               m_currentCond = _loc3_;
               m_showStatusArr[_loc3_] = _loc2_.rewardStatus + 1;
            }
            else
            {
               m_showStatusArr[_loc3_] = 0;
            }
            _loc3_++;
         }
         _loc3_ = m_currentCond + 2;
         while(_loc3_ <= 7)
         {
            m_showStatusArr[_loc3_] = -1;
            _loc3_++;
         }
         if(param1)
         {
            this.updateMainView();
         }
      }
      
      public function get showStatusArr() : Array
      {
         return m_showStatusArr;
      }
      
      public function get currentCond() : int
      {
         return m_currentCond;
      }
      
      public function requestReward(param1:int) : void
      {
         if(m_rewardTaskData)
         {
            return;
         }
         var _loc2_:ExpedTreeTaskData = this.getTaskDataByIndex(param1);
         if(!_loc2_)
         {
            return;
         }
         if(!CommonUtils.checkBagEnoughWithId(_loc2_.rewardList))
         {
            return;
         }
         m_rewardTaskData = _loc2_;
         ExpedTreeSend.requestTaskReward(param1);
      }
      
      public function receiveReward() : void
      {
         var _loc3_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         var _loc2_:PropBaseData = null;
         if(m_rewardTaskData)
         {
            _loc3_ = "恭喜你获得";
            _loc1_ = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
            _loc1_.yesLabel = "太棒了";
            for each(var _loc4_:Array in m_rewardTaskData.rewardList)
            {
               _loc2_ = GameData.g_propList.getProp(_loc4_[0]);
               if(_loc2_)
               {
                  _loc2_.curHeapNum = _loc4_[1];
                  _loc1_.pustProp(_loc2_);
               }
            }
            PromptWindowControl.getInstance().prompt(_loc1_);
            m_rewardTaskData = null;
         }
      }
      
      public function requestExchange(param1:CommonExchangeItemData) : void
      {
         if(param1 && CommonUtils.checkBagEnoughWithData([param1.prop]))
         {
            ExpedTreeSend.requestExchangeItem(param1.id);
         }
      }
      
      public function openPanelMainView() : void
      {
         if(!m_panelMainView)
         {
            m_panelMainView = new ExpedTreemanMainView();
         }
         if(!m_panelMainView.isPopUp)
         {
            m_panelMainView.show();
         }
      }
      
      public function windowClose() : void
      {
         if(m_panelMainView && m_panelMainView.isPopUp && m_panelMainView.visible == true)
         {
            m_panelMainView.windowClose();
         }
      }
      
      public function updateMainView() : void
      {
         if(m_panelMainView && m_panelMainView.isPopUp && m_panelMainView.visible == true)
         {
            m_panelMainView.readyToUpdateWhenMainData();
         }
      }
      
      public function openPanelExchange() : void
      {
         if(!m_panelExchange)
         {
            m_panelExchange = new ExpedTreemanExhangeView();
         }
         if(!m_panelExchange.isPopUp)
         {
            m_panelExchange.show();
         }
      }
      
      public function updatePanelExchange() : void
      {
         if(m_panelExchange && m_panelExchange.isPopUp)
         {
            m_panelExchange.updatePanel();
         }
         SecretShopControl.getInstance().updateMainPanel();
      }
      
      public function checkOpenExchangePanel() : Boolean
      {
         return m_panelExchange && m_panelExchange.isPopUp;
      }
   }
}

