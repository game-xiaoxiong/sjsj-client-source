package newFunc.hellSevenGod
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import func.specialReward.SpecialRewardControl;
   import newFunc.soulSolvingActivity.soulSolvingActivityPanel;
   import utils.CommonUtils;
   
   public class HellSeventGodControl
   {
      
      private static var m_instance:HellSeventGodControl;
      
      private static var g_protectData:Array;
      
      private var m_panel:HellSevsnGodPanel;
      
      private var m_taskPanel:HellSevsnGodTaskPanel;
      
      private var m_protectPanel:HellSevenGodProtectPanel;
      
      public var m_curProtect:int;
      
      public var activityPoint:int = -1;
      
      public var bigRewardStatus:int = 0;
      
      public var propNum:int = 0;
      
      public var HIDE_MSG:Boolean = false;
      
      private var g_protectData:Object;
      
      private var taskCfgList:Object;
      
      private var lotteryCFGList:Array;
      
      public var lotteryList:Array = [];
      
      public var taskRewardList:Array = [];
      
      private var m_soulPanel:soulSolvingActivityPanel;
      
      public function HellSeventGodControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         HellSevenGodProtectData();
         initTaskCFG();
         this.initLotteryCFG();
         Global.g_LocalEvents.addEventListener("NEW_CLOSE_PANEL",onClose);
      }
      
      public static function getInstance() : HellSeventGodControl
      {
         if(!m_instance)
         {
            m_instance = new HellSeventGodControl();
         }
         return m_instance;
      }
      
      public function onClose(param1:GameEvent) : void
      {
         closeSoulPanel();
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new HellSevsnGodPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         HellSevenGodSend.requestAllData();
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function openTaskPanel() : void
      {
         if(!m_taskPanel)
         {
            m_taskPanel = new HellSevsnGodTaskPanel();
         }
         if(!m_taskPanel.isPopUp)
         {
            m_taskPanel.show();
         }
      }
      
      public function updateTaskPanel() : void
      {
         if(m_taskPanel)
         {
            m_taskPanel.update();
         }
      }
      
      public function openProtectPanel() : void
      {
         if(!m_protectPanel)
         {
            m_protectPanel = new HellSevenGodProtectPanel();
         }
         if(!m_protectPanel.isPopUp)
         {
            m_protectPanel.show();
         }
      }
      
      public function closeTaskPanel() : void
      {
         if(m_taskPanel && m_taskPanel.isPopUp)
         {
            m_taskPanel.hide();
         }
      }
      
      public function updateProtectPanel() : void
      {
         if(m_protectPanel)
         {
            m_protectPanel.update(HellSeventGodControl.getInstance().m_curProtect);
         }
      }
      
      public function checkCanGetBigReward() : Boolean
      {
         return this.bigRewardStatus == 0 && this.activityPoint == 7;
      }
      
      public function cheakOpenProtecter(param1:int) : int
      {
         if(param1 < this.activityPoint)
         {
            return 2;
         }
         if(param1 == this.activityPoint)
         {
            return 1;
         }
         return 0;
      }
      
      private function HellSevenGodProtectData() : void
      {
         g_protectData = Global.g_ResourcesManager.getResXMLObject("propHellSevenGod");
      }
      
      public function oneProtectData(param1:int) : Object
      {
         var _loc3_:int = 0;
         for each(var _loc2_:Object in g_protectData)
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
      
      private function initTaskCFG() : void
      {
         taskCfgList = Global.g_ResourcesManager.getResXMLObject("propHellSevenGodTask");
      }
      
      public function getTaskCFG(param1:int, param2:int = 0) : Object
      {
         var _loc3_:Object = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         for each(_loc3_ in taskCfgList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc5_ = int(_loc3_["SN"]);
               _loc4_ = int(_loc3_["tag"]);
               if((param2 == 0 || param2 == _loc4_) && param1 == _loc5_)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      private function initLotteryCFG() : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         lotteryCFGList = [];
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propHellSevenLottery");
         for each(var _loc1_:Object in _loc3_)
         {
            if(!(_loc1_ is String))
            {
               _loc2_ = int(_loc1_["Type"]);
               _loc4_ = int(_loc1_["RewardId"]);
               _loc5_ = CommonUtils.readRewardArrFromXML(_loc1_["RewardList"]);
               lotteryCFGList[_loc4_] = _loc5_[0];
            }
         }
      }
      
      public function getLotteryById(param1:int) : PropBaseData
      {
         return lotteryCFGList[param1 + 1];
      }
      
      public function sortTask() : void
      {
         this.taskRewardList.sort(compareTask);
      }
      
      private function compareTask(param1:Array, param2:Array) : int
      {
         var _loc6_:Object = null;
         var _loc3_:Object = null;
         var _loc5_:int = HellSeventGodControl.getInstance().checkStarTaskStatus(param1);
         var _loc4_:int = HellSeventGodControl.getInstance().checkStarTaskStatus(param2);
         if(_loc5_ == _loc4_)
         {
            _loc6_ = HellSeventGodControl.getInstance().getTaskCFG(param1[0]);
            _loc3_ = HellSeventGodControl.getInstance().getTaskCFG(param2[0]);
            return int(_loc6_["SN"]) - int(_loc3_["SN"]);
         }
         return _loc4_ - _loc5_;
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
            _loc2_ = HellSeventGodControl.getInstance().getTaskCFG(param1[0]);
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
      
      public function updateSevenGodReadRedot() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:Array = taskRewardList;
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
         SpecialRewardControl.getInstance().updateCount(101,_loc1_);
      }
      
      public function openSoulPanel() : void
      {
         if(!m_soulPanel)
         {
            m_soulPanel = new soulSolvingActivityPanel();
         }
         if(!m_soulPanel.isPopUp)
         {
            m_soulPanel.show();
         }
         HellSevenGodSend.requestAllData();
      }
      
      public function updateSoulPanel() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.update();
         }
      }
      
      public function closeSoulPanel() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.hide();
         }
      }
   }
}

