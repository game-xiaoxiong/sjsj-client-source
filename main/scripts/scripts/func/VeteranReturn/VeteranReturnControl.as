package func.VeteranReturn
{
   import cfg.Global;
   import func.VeteranReturn.Vnew.VeteranReturnNewControl;
   import func.mission.MissionModule;
   import func.specialReward.SpecialRewardControl;
   import ui.topButton.TopButtonControl;
   
   public class VeteranReturnControl
   {
      
      private static var m_instance:VeteranReturnControl;
      
      public var isOpen:int;
      
      public var isReturn:int = -1;
      
      public var chivalrous:int;
      
      public var day:int = 0;
      
      private var taskArr:Array;
      
      private var rewardArr:Array;
      
      public var soulId:int;
      
      public var scorePoint:int;
      
      public var notOpen:int = 0;
      
      private var m_rewardPanel:VeteranReturnRewardPanel;
      
      private var m_panel:VeteranReturnPanel;
      
      private var m_openPanel:VeteranReturnOpenPanel;
      
      private var m_shopPanel:VeteranReturnShopPanel;
      
      private var veteranReturnData:Object;
      
      private var taskList:Array;
      
      public var bigReward:Array;
      
      public function VeteranReturnControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initData();
      }
      
      public static function getInstance() : VeteranReturnControl
      {
         if(!m_instance)
         {
            m_instance = new VeteranReturnControl();
         }
         return m_instance;
      }
      
      public function openRewardPanel() : void
      {
         if(notOpen == 1)
         {
            return;
         }
         if(!m_rewardPanel)
         {
            m_rewardPanel = new VeteranReturnRewardPanel();
         }
         if(!m_rewardPanel.isPopUp)
         {
            m_rewardPanel.show();
         }
      }
      
      public function closeRewardPanel() : void
      {
         if(m_rewardPanel)
         {
            m_rewardPanel.hide();
         }
      }
      
      public function getOnceRewardSuccess() : void
      {
         if(notOpen == 1)
         {
            return;
         }
         if(this.m_rewardPanel && this.m_rewardPanel.isPopUp)
         {
            this.m_rewardPanel.hide();
         }
         this.openisPanel();
      }
      
      public function getSoulRewardSuccess() : void
      {
         if(notOpen == 1)
         {
            return;
         }
         if(this.m_openPanel && this.m_openPanel.isPopUp)
         {
            this.m_openPanel.hide();
         }
         this.openPanel();
      }
      
      public function openPanel() : void
      {
         if(notOpen == 1)
         {
            return;
         }
         if(!m_panel)
         {
            m_panel = new VeteranReturnPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         VeteranReturnSend.requestVeteranReturnData();
         MissionModule.getInstance().hideMissionListPanel();
      }
      
      public function checkOpenPanel() : void
      {
         if(notOpen == 1)
         {
            return;
         }
         VeteranReturnNewControl.getInstance().openPanel();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function openisPanel() : void
      {
         if(notOpen == 1)
         {
            return;
         }
         if(!m_openPanel)
         {
            m_openPanel = new VeteranReturnOpenPanel();
         }
         if(!m_openPanel.isPopUp)
         {
            m_openPanel.show();
         }
      }
      
      public function closePanel() : void
      {
         if(this.m_panel)
         {
            this.m_panel.hide();
         }
      }
      
      public function openShopPanel() : void
      {
         if(notOpen == 1)
         {
            return;
         }
         if(!m_shopPanel)
         {
            m_shopPanel = new VeteranReturnShopPanel();
         }
         if(!m_shopPanel.isPopUp)
         {
            m_shopPanel.show();
         }
      }
      
      private function initData() : void
      {
         veteranReturnData = Global.g_ResourcesManager.getResXMLObject("propVeteranReturn");
         taskList = [];
      }
      
      public function getTaskDay(param1:int) : Array
      {
         if(taskList)
         {
            if(taskList[param1])
            {
               return taskList[param1];
            }
         }
         return [];
      }
      
      public function receiveData(param1:int, param2:int, param3:Array) : void
      {
         isReturn = param1;
         day = param2;
         taskArr = param3;
         update();
      }
      
      public function updateVeteranReturnRedot() : void
      {
         var _loc7_:Object = null;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Boolean = false;
         var _loc6_:int = 0;
         if(this.taskArr && this.taskArr.length > 0)
         {
            _loc7_ = Global.g_ResourcesManager.getResXMLObject("propVeteranReturn");
            for each(var _loc2_:Object in _loc7_)
            {
               if(_loc2_ && !(_loc2_ is String))
               {
                  _loc3_ = int(_loc2_["Id"]);
                  _loc1_ = int(_loc2_["Progress"]);
                  _loc5_ = this.getTaskProgress(_loc3_);
                  _loc4_ = this.checkGetTaskReward(_loc3_);
                  if(_loc5_ >= _loc1_ && !_loc4_ && day >= int(_loc2_["Day"]))
                  {
                     _loc6_ += 1;
                  }
               }
            }
         }
         SpecialRewardControl.getInstance().updateCount(111,_loc6_);
         TopButtonControl.getInstance().showVeteranReturnRoundEffect(_loc6_ > 0);
      }
      
      public function checkRedot() : Boolean
      {
         var _loc6_:Object = null;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Boolean = false;
         if(this.taskArr && this.taskArr.length > 0)
         {
            _loc6_ = Global.g_ResourcesManager.getResXMLObject("propVeteranReturn");
            for each(var _loc2_:Object in _loc6_)
            {
               if(_loc2_ && !(_loc2_ is String))
               {
                  _loc3_ = int(_loc2_["Id"]);
                  _loc1_ = int(_loc2_["Progress"]);
                  _loc5_ = this.getTaskProgress(_loc3_);
                  _loc4_ = this.checkGetTaskReward(_loc3_);
                  if(_loc5_ >= _loc1_ && !_loc4_ && day >= int(_loc2_["Day"]))
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
      
      public function getTaskProgress(param1:int) : int
      {
         if(taskArr && taskArr[param1])
         {
            return taskArr[param1][0];
         }
         return 0;
      }
      
      public function checkGetTaskReward(param1:int) : Boolean
      {
         if(taskArr)
         {
            return taskArr[param1][1] == 1;
         }
         return false;
      }
      
      public function getReward(param1:int) : int
      {
         if(rewardArr)
         {
            return rewardArr[param1];
         }
         return 0;
      }
   }
}

