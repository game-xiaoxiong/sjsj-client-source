package func.destinyTrial
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import func.specialReward.SpecialRewardControl;
   import net.protocol.destinyTrial.Send;
   import utils.StringUtil;
   
   public class DestinyTrialControl
   {
      
      private static var g_instance:DestinyTrialControl;
      
      private var isInit:Boolean;
      
      public var currId:int = 1;
      
      public var currLvl:int;
      
      public var currExp:int;
      
      public var openType:int;
      
      public var destinyTrialCfg:Object;
      
      public var taskList:Array = [];
      
      public var lvlRewardList:Array = [];
      
      public var lvlRewardCfgList:Array = [];
      
      public var taskCfgList:Array = [];
      
      public var normalBigRewardList:Vector.<PropBaseData>;
      
      public var rareBigRewardList:Vector.<PropBaseData>;
      
      public var lastOpenType:int;
      
      private var lvlList:Array = [];
      
      public var socialExpGet:Boolean = false;
      
      public var socicalExp:int;
      
      public var myHelpList:Array = [];
      
      public var helpMeList:Array = [];
      
      public var hasLevelRewardGet:Boolean = false;
      
      public var refreshAllSocialRender:Boolean = true;
      
      public var socialRender:TrialSocialRender;
      
      public var startTime:int;
      
      public var endTime:int;
      
      public var isResetReward:int;
      
      private var m_buyPanel:DestinyTrialBuy;
      
      private var m_resetPanel:DestinyTrialReset;
      
      private var m_destinyTrailPanel:DestinyTrialPanel;
      
      private var m_destinyTrialOpen:DestinyTrialOpenPanel;
      
      private var redPointCount:int;
      
      public function DestinyTrialControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : DestinyTrialControl
      {
         if(!g_instance)
         {
            g_instance = new DestinyTrialControl();
         }
         return g_instance;
      }
      
      public function openBuyPanel() : void
      {
         if(!m_buyPanel)
         {
            m_buyPanel = new DestinyTrialBuy();
         }
         if(!m_buyPanel.isPopUp)
         {
            m_buyPanel.show();
         }
         m_buyPanel.update();
      }
      
      public function closeBuyPanel() : void
      {
         if(m_buyPanel && m_buyPanel.isPopUp)
         {
            m_buyPanel.hide();
         }
      }
      
      public function openRestPanel() : void
      {
         if(!m_resetPanel)
         {
            m_resetPanel = new DestinyTrialReset();
         }
         if(!m_resetPanel.isPopUp)
         {
            m_resetPanel.show();
         }
         m_resetPanel.update();
      }
      
      public function closeResetPanel() : void
      {
         if(m_resetPanel && m_resetPanel.isPopUp)
         {
            m_resetPanel.hide();
         }
      }
      
      public function setDestinyTrialCfg() : void
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:LvlRewardData = null;
         var _loc4_:int = 0;
         if(!isInit)
         {
            isInit = true;
            _loc1_ = Global.g_ResourcesManager.getResXMLObject("propDestinyTrial");
            for each(_loc2_ in _loc1_)
            {
               if(_loc2_ && !(_loc2_ is String))
               {
                  if(this.currId == int(_loc2_["Id"]))
                  {
                     this.destinyTrialCfg = _loc2_;
                     break;
                  }
               }
            }
            if(this.destinyTrialCfg)
            {
               initBigRewardList();
               initDestinyTrialTaskCfg();
               initDestinyTrialExchangeCfg();
               _loc4_ = 1;
               while(_loc4_ < 151)
               {
                  _loc3_ = new LvlRewardData();
                  _loc3_.initData(_loc4_);
                  lvlList.push(_loc3_);
                  _loc4_++;
               }
            }
         }
      }
      
      private function initBigRewardList() : void
      {
         normalBigRewardList = StringUtil.readRewardVecFromXML(destinyTrialCfg["Overview"]);
         rareBigRewardList = StringUtil.readRewardVecFromXML(destinyTrialCfg["SeniorOverview"]);
      }
      
      private function initDestinyTrialTaskCfg() : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDestinytrialTask");
         taskCfgList[1] = [];
         taskCfgList[2] = [];
         taskCfgList[3] = [];
         for each(_loc3_ in _loc1_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_["ResetType"]);
               _loc2_ = int(_loc3_["TrialId"]);
               if(this.currId == _loc2_)
               {
                  if(taskCfgList[_loc4_])
                  {
                     taskCfgList[_loc4_].push(_loc3_);
                  }
               }
            }
         }
      }
      
      private function initDestinyTrialExchangeCfg() : void
      {
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDestinytrialExchange");
         lvlRewardCfgList[0] = [];
         lvlRewardCfgList[1] = [];
         for each(_loc4_ in _loc1_)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc2_ = int(_loc4_["TrialId"]);
               _loc5_ = int(_loc4_["ExchangeType"]);
               _loc3_ = int(_loc4_["Level"]);
               if(this.currId == _loc2_)
               {
                  lvlRewardCfgList[_loc5_][_loc3_] = _loc4_;
               }
            }
         }
      }
      
      private function getRewardList(param1:Array) : Array
      {
         var _loc6_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:String = "";
         var _loc5_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = StringUtil.extractStringToIntArray(param1[_loc4_]);
            _loc6_ = GameData.g_propList.getProp(_loc5_[0]);
            if(_loc6_)
            {
               _loc6_.curHeapNum = _loc5_[1];
               _loc2_.push(_loc6_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function checkSocialStatus(param1:int) : int
      {
         var _loc2_:int = 0;
         if(this.checkIsHelpMe(param1) && this.checkMyHelped(param1))
         {
            _loc2_ = 2;
         }
         else if(this.checkIsHelpMe(param1))
         {
            _loc2_ = 3;
         }
         else if(this.checkMyHelped(param1))
         {
            _loc2_ = 1;
         }
         return _loc2_;
      }
      
      private function checkIsHelpMe(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.helpMeList.length)
         {
            if(this.helpMeList[_loc2_] == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      private function checkMyHelped(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.myHelpList.length)
         {
            if(this.myHelpList[_loc2_] == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function getLvlRewardCfg(param1:int, param2:int) : Vector.<PropBaseData>
      {
         var _loc5_:Vector.<PropBaseData> = undefined;
         var _loc7_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc3_:Vector.<PropBaseData> = new Vector.<PropBaseData>();
         var _loc4_:Object = lvlRewardCfgList[param2][param1];
         if(_loc4_)
         {
            _loc5_ = StringUtil.readRewardVecFromXML(_loc4_["RewardList"]);
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc7_ = _loc5_[_loc6_];
               if(_loc7_)
               {
                  _loc3_.push(_loc7_);
               }
               _loc6_++;
            }
         }
         return _loc3_;
      }
      
      public function openDestinyTrial() : void
      {
         if(!m_destinyTrailPanel)
         {
            m_destinyTrailPanel = new DestinyTrialPanel();
         }
         this.setDestinyTrialCfg();
         this.hasLevelRewardGet = false;
         m_destinyTrailPanel.show();
         if(startTime == 0)
         {
            Send.sendDestinyTrialStart();
         }
         Send.sendGetDestinyTrialInfo();
      }
      
      public function closeDestinyTrial() : void
      {
         if(m_destinyTrailPanel && m_destinyTrailPanel.isPopUp)
         {
            m_destinyTrailPanel.hide();
         }
      }
      
      public function get destinyTrialPanel() : DestinyTrialPanel
      {
         if(this.checkOpenPanel())
         {
            return m_destinyTrailPanel;
         }
         return null;
      }
      
      public function openDestinyTrialOpen(param1:int = 1) : void
      {
         if(!m_destinyTrialOpen)
         {
            m_destinyTrialOpen = new DestinyTrialOpenPanel();
         }
         m_destinyTrialOpen.openIndex = param1;
         m_destinyTrialOpen.show();
      }
      
      public function closeDestinyTrialOpen() : void
      {
         if(m_destinyTrialOpen && m_destinyTrialOpen.isPopUp)
         {
            m_destinyTrialOpen.hide();
         }
      }
      
      public function updatePanelData() : void
      {
         if(this.checkOpenPanel())
         {
            m_destinyTrailPanel.Update();
         }
         this.setDestinyTrialCfg();
         this.updateRedot();
      }
      
      public function updateTaskList() : void
      {
         if(checkOpenPanel())
         {
            m_destinyTrailPanel.updateTaskList();
         }
      }
      
      public function updateRedot() : void
      {
         var _loc2_:int = 0;
         redPointCount = 0;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            this.getTaskRedPoint(_loc2_ + 1);
            _loc2_++;
         }
         var _loc1_:int = redPointCount + this.getLevelRewardRedot();
         SpecialRewardControl.getInstance().updateCount(41,_loc1_);
      }
      
      private function getTaskRedPoint(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = getTaskByGroup(param1);
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            if(getTaskRewardStatus(_loc3_[_loc2_]) == 2)
            {
               redPointCount += 1;
            }
            _loc2_++;
         }
      }
      
      private function getLevelRewardRedot() : int
      {
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < this.lvlRewardCfgList.length)
         {
            _loc2_ = this.lvlRewardCfgList[_loc5_];
            if(_loc2_)
            {
               _loc6_ = 1;
               while(_loc6_ < _loc2_.length)
               {
                  _loc3_ = _loc2_[_loc6_];
                  _loc4_ = int(_loc3_["Level"]);
                  if(getLevelRewardStatusByType(_loc4_,_loc5_) == 3)
                  {
                     _loc1_ += 1;
                  }
                  _loc6_++;
               }
            }
            _loc5_++;
         }
         return _loc1_;
      }
      
      public function checkOpenPanel() : Boolean
      {
         if(m_destinyTrailPanel && m_destinyTrailPanel.isPopUp)
         {
            return true;
         }
         return false;
      }
      
      private function compareTask(param1:Object, param2:Object) : int
      {
         var _loc4_:int = getTaskRewardStatus(param1);
         var _loc3_:int = getTaskRewardStatus(param2);
         if(_loc4_ == _loc3_)
         {
            return int(param1["SN"]) - int(param2["SN"]);
         }
         return _loc3_ - _loc4_;
      }
      
      private function compareLevel(param1:LvlRewardData, param2:LvlRewardData) : int
      {
         if(param1.status == param2.status)
         {
            return param1.lvl - param2.lvl;
         }
         return param2.status - param1.status;
      }
      
      public function getLevelRewardStatusByType(param1:int, param2:int) : int
      {
         var _loc4_:Vector.<PropBaseData> = undefined;
         var _loc5_:int = 2;
         var _loc3_:Array = lvlRewardList[param2];
         if(_loc3_)
         {
            if(_loc3_[param1])
            {
               return 0;
            }
         }
         if(param2 == 0)
         {
            _loc4_ = DestinyTrialControl.getInstance().getLvlRewardCfg(param1,0);
            if(!_loc4_ || _loc4_.length == 0)
            {
               return 2;
            }
         }
         if(this.currLvl >= param1 && this.openType >= param2)
         {
            _loc5_ = 3;
         }
         return _loc5_;
      }
      
      public function getTaskRewardRedot() : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.taskList.length)
         {
            _loc1_ = int(this.taskList[_loc3_][0]);
            if(getTaskRewardStatus(_loc1_) == 2)
            {
               _loc2_ += 1;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getTaskRewardStatus(param1:Object) : int
      {
         var _loc3_:int = 1;
         var _loc4_:int = int(param1["SN"]);
         var _loc2_:Array = getTaskStatusData(_loc4_);
         if(_loc2_.length > 0 && param1)
         {
            if(_loc2_[3] == 1)
            {
               _loc3_ = 0;
            }
            else if(_loc2_[1] >= int(param1["Progress"]))
            {
               _loc3_ = 2;
            }
         }
         return _loc3_;
      }
      
      public function getTaskStatusData(param1:int) : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < this.taskList.length)
         {
            _loc2_ = this.taskList[_loc3_];
            if(_loc2_[0] == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getTaskCfg(param1:int, param2:int) : Object
      {
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc3_:Array = this.taskCfgList[param2];
         if(_loc3_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc5_];
               if(_loc4_)
               {
                  if(param1 == int(_loc4_["SN"]))
                  {
                     return _loc4_;
                  }
               }
               _loc5_++;
            }
         }
         return _loc4_;
      }
      
      public function getTaskByGroup(param1:int) : Array
      {
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc2_:Array = this.taskCfgList[param1];
         var _loc3_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc5_];
            if(_loc4_)
            {
               if(checkTaskShow(int(_loc4_["SN"])))
               {
                  _loc3_.push(_loc4_);
               }
            }
            _loc5_++;
         }
         _loc3_.sort(compareTask);
         return _loc3_;
      }
      
      public function checkTaskShow(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.taskList.length)
         {
            if(this.taskList[_loc2_][0] == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function getLevelExp(param1:*) : int
      {
         var _loc2_:int = 0;
         var _loc3_:Object = lvlRewardCfgList[0][param1];
         if(_loc3_)
         {
            if(param1 == int(_loc3_["Level"]))
            {
               _loc2_ = int(_loc3_["Exp"]);
            }
         }
         return _loc2_;
      }
      
      public function getLvlRewardList() : Array
      {
         var _loc3_:LvlRewardData = null;
         var _loc4_:int = 0;
         var _loc1_:Array = [];
         var _loc2_:int = 50;
         if(currLvl >= _loc2_)
         {
            currLvl = 50;
         }
         _loc4_ = 0;
         while(_loc4_ < lvlList.length)
         {
            _loc3_ = lvlList[_loc4_];
            if(_loc3_.lvl <= _loc2_)
            {
               _loc3_.updateStatus();
               _loc1_.push(_loc3_);
            }
            _loc4_++;
         }
         _loc1_.sort(compareLevel);
         return _loc1_;
      }
      
      public function getLevelUpCost() : int
      {
         var _loc1_:int = 0;
         if(this.lastOpenType > 0)
         {
            _loc1_ = int(this.destinyTrialCfg["RenewSeniorOpenCost"]) - int(this.destinyTrialCfg["RenewOpenCost"]);
         }
         else
         {
            _loc1_ = int(this.destinyTrialCfg["SeniorOpenCost"]) - int(this.destinyTrialCfg["OpenCost"]);
         }
         return _loc1_;
      }
   }
}

