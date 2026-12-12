package newFunc.goldWeaponRise
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import func.specialReward.SpecialRewardControl;
   import utils.CommonUtils;
   
   public class GoldWeaponRiseControl
   {
      
      private static var m_instance:GoldWeaponRiseControl;
      
      public var HIDE_MSG:Boolean = false;
      
      private var m_panel:GoldWeaponRisePanel;
      
      private var taskCfgList:Object;
      
      private var lotteryCFGList:Array;
      
      public var lotteryList:Array = [];
      
      public var taskRewardList:Array = [];
      
      public function GoldWeaponRiseControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         this.initTaskCFG();
         this.initLotteryCFG();
         Global.g_LocalEvents.addEventListener("GOLDWEAPON_CLOSE_PANEL",onClose);
      }
      
      public static function getInstance() : GoldWeaponRiseControl
      {
         if(!m_instance)
         {
            m_instance = new GoldWeaponRiseControl();
         }
         return m_instance;
      }
      
      public function onClose(param1:GameEvent) : void
      {
         closePanel();
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new GoldWeaponRisePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         GoldWeaponRiseSend.requestAllData();
      }
      
      public function updatePanel() : void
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
      
      private function initTaskCFG() : void
      {
         taskCfgList = Global.g_ResourcesManager.getResXMLObject("propGoldWeaponRiseTask");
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
      
      private function initLotteryCFG() : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         lotteryCFGList = [];
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propGoldWeaponRiseLottery");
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
      
      public function getBoxNumById(param1:int) : int
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < lotteryList.length)
         {
            if(param1 == lotteryList[_loc2_][0])
            {
               return lotteryList[_loc2_][1];
            }
            _loc2_++;
         }
         return undefined;
      }
      
      private function compareTask(param1:Array, param2:Array) : int
      {
         var _loc6_:Object = null;
         var _loc3_:Object = null;
         var _loc5_:int = GoldWeaponRiseControl.getInstance().checkStarTaskStatus(param1);
         var _loc4_:int = GoldWeaponRiseControl.getInstance().checkStarTaskStatus(param2);
         if(_loc5_ == _loc4_)
         {
            _loc6_ = GoldWeaponRiseControl.getInstance().getTaskCFG(param1[0]);
            _loc3_ = GoldWeaponRiseControl.getInstance().getTaskCFG(param2[0]);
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
            _loc4_ = 0;
         }
         else
         {
            _loc2_ = GoldWeaponRiseControl.getInstance().getTaskCFG(param1[0]);
            _loc3_ = int(_loc2_["Progress"]);
            if(param1[1] >= _loc3_)
            {
               _loc4_ = 2;
            }
            else
            {
               _loc4_ = 1;
            }
         }
         return _loc4_;
      }
      
      public function sortTask() : void
      {
         this.taskRewardList.sort(compareTask);
      }
      
      public function updateSevenGodReadRedot() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:Array = taskRewardList;
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            switch(this.checkStarTaskStatus(_loc3_[_loc2_]) - 2)
            {
               case 0:
                  _loc1_ += 1;
            }
            _loc2_++;
         }
         SpecialRewardControl.getInstance().updateCount(108,_loc1_);
      }
   }
}

