package newFunc.newPlayerSave
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.skill.HitTestCampManage;
   import data.propData.PropBaseData;
   import func.specialReward.SpecialRewardControl;
   import newFunc.newPlayerSave2.NewPlayerSavePanel2;
   import newFunc.newPlayerSave2.scroll.NPSLvData;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   
   public class NewPlayerSaveControl implements ITween
   {
      
      private static var m_instance:NewPlayerSaveControl;
      
      private static const REWARD_TYPE1:int = 1;
      
      private static const REWARD_TYPE2:int = 2;
      
      private static const REWARD_TYPE3:int = 3;
      
      private static const REWARD_TYPE4:int = 4;
      
      private static const REWARD_TYPE5:int = 5;
      
      private static const REWARD_TYPE6:int = 6;
      
      private static const REWARD_TYPE8:int = 8;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      public var loginList:Array = [];
      
      public var signList:Array = [];
      
      public var chargeList:Array = [];
      
      public var taskArr:Array = [];
      
      public var proRewardArr:Array = [];
      
      public var taoYuanArr:Array = [];
      
      public var lotteryArr:Array = [];
      
      public var lv1Arr:Array = [];
      
      public var lv2Arr:Array = [];
      
      public var lotteryResultList:Array = [];
      
      private var m_panel:NewPlayerSavePanel2;
      
      public var m_deltaTime:int = 0;
      
      private var g_taskArr:Array;
      
      public var m_currentTaskType:int = 1;
      
      private var g_lotteryRewardArr:Array;
      
      private var g_lvArr:Array;
      
      private var rewardCFGList:Object;
      
      public var m_selectSoulIndex:int = 0;
      
      public var m_lvItemList:Vector.<NPSLvData>;
      
      public var m_redPointTabList:Array = [0,0,0,0,0];
      
      public var m_loginTime:int;
      
      public var m_chargeGold:int;
      
      public var m_activityDay:int;
      
      public var m_signDay:int;
      
      public var m_finishTime:int;
      
      public var m_status:int;
      
      public var m_loginDay:int;
      
      public var m_exp:int;
      
      public var m_lv:int;
      
      public var m_isBuy:int;
      
      public var m_lotteryMaterialCount:int;
      
      public var m_totalLotteryCount:int;
      
      public var m_stone1State:int;
      
      public var m_stone2State:int;
      
      public var m_stone3State:int;
      
      public var m_progressCount:int;
      
      public var m_point1:int = 0;
      
      public var m_point2:int = 0;
      
      public var m_point3:int = 0;
      
      public function NewPlayerSaveControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
         this.initCFG();
         this.initTaskConfig();
         this.initLotteryRewardConfig();
         this.initLvConfig();
      }
      
      public static function getInstance() : NewPlayerSaveControl
      {
         if(!m_instance)
         {
            m_instance = new NewPlayerSaveControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new NewPlayerSavePanel2();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         NewPlayerSaveSend.requestAllData();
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
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      private function isCanGetMoreLoginReward() : Boolean
      {
         if(this.loginList[15] == 1 && this.loginList[30] == 1 && this.loginList[45] == 1 && this.loginList[60] == 1)
         {
            return false;
         }
         return true;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = this.m_loginTime * 1000;
         if(this.m_status && this.isCanGetMoreLoginReward() && _loc4_ <= 3600000)
         {
            m_deltaTime += param1;
            frameCount = frameCount + 1;
            if(!HitTestCampManage.getCompanionMap(1))
            {
               return;
            }
            frameTime += 33;
            if(frameTime >= 1000 || !needWait)
            {
               frameTime = 0;
               if(m_deltaTime >= 1000)
               {
                  if(this.loginList[15] == 0 && _loc4_ < 900000)
                  {
                     _loc3_ = 900000;
                  }
                  if(this.loginList[30] == 0 && _loc4_ >= 900000 && _loc4_ < 1800000)
                  {
                     _loc3_ = 1800000;
                  }
                  if(this.loginList[45] == 0 && _loc4_ >= 1800000 && _loc4_ < 2700000)
                  {
                     _loc3_ = 2700000;
                  }
                  if(this.loginList[60] == 0 && _loc4_ >= 2700000 && _loc4_ < 3600000)
                  {
                     _loc3_ = 3600000;
                  }
                  _loc2_ = _loc3_ - _loc4_;
                  if(_loc2_ - m_deltaTime <= 0)
                  {
                     NewPlayerSaveSend.requestAllData();
                     m_deltaTime = 0;
                  }
                  if(this.m_panel && this.m_panel.isPopUp)
                  {
                     this.m_panel.updatePage1();
                  }
               }
            }
         }
      }
      
      private function initTaskConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propNewPlayerSaveTask");
         g_taskArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_taskArr.push(_loc2_);
            }
         }
      }
      
      public function setCurrentTaskType(param1:int) : void
      {
         m_currentTaskType = param1;
         this.m_panel.updatePage2();
      }
      
      public function getTaskData(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_taskArr)
         {
            initTaskConfig();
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
      
      private function initLotteryRewardConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propNewPlayerSaveLottery");
         g_lotteryRewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_lotteryRewardArr.push(_loc2_);
            }
         }
      }
      
      public function getLotteryReward(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_lotteryRewardArr)
         {
            initLotteryRewardConfig();
         }
         for each(var _loc2_:Object in g_lotteryRewardArr)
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
      
      public function getRatioDesc() : String
      {
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:PropBaseData = null;
         if(!g_lotteryRewardArr)
         {
            initLotteryRewardConfig();
         }
         var _loc1_:String = "";
         _loc2_ = 1;
         while(_loc2_ < g_lotteryRewardArr.length)
         {
            _loc4_ = CommonUtils.readRewardArrFromXML(g_lotteryRewardArr[_loc2_]["RewardList"]);
            _loc3_ = _loc4_[0];
            if(_loc3_ != null)
            {
               _loc1_ = _loc1_ + "<font color=\'#00FF00\'>" + _loc2_ + ".</font>" + _loc3_.name + "*" + _loc3_.curHeapNum + ":<font color=\'#FFFF00\'> " + int(Number(g_lotteryRewardArr[_loc2_]["Ratio"])) + "%</font>\n";
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function initLvConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propNewPlayerSaveLv");
         g_lvArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_lvArr.push(_loc2_);
            }
         }
      }
      
      public function getLvReward(param1:int, param2:int) : Object
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(!g_lvArr)
         {
            initLvConfig();
         }
         for each(var _loc3_:Object in g_lvArr)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_["Cond"]);
               _loc5_ = int(_loc3_["Type"]);
               if(param1 == _loc4_ && param2 == _loc5_)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      private function initCFG() : void
      {
         rewardCFGList = Global.g_ResourcesManager.getResXMLObject("propNewPlayerSave");
      }
      
      public function getRewardCFG1(param1:*) : Object
      {
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         for each(_loc4_ in rewardCFGList)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc2_ = int(_loc4_["Type"]);
               _loc3_ = int(_loc4_["Cond"]);
               if(_loc2_ == 1 && param1 == _loc3_)
               {
                  return _loc4_;
               }
            }
         }
         return null;
      }
      
      public function getRewardCFG2(param1:int, param2:int) : Object
      {
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         for each(_loc4_ in rewardCFGList)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc5_ = int(_loc4_["Type"]);
               _loc3_ = int(_loc4_["CondType"]);
               _loc6_ = int(_loc4_["Cond"]);
               if(_loc5_ == 2 && _loc3_ == param2 && param1 == _loc6_)
               {
                  return _loc4_;
               }
            }
         }
         return null;
      }
      
      public function getRewardCFG3(param1:int) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         for each(_loc2_ in rewardCFGList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Type"]);
               _loc4_ = int(_loc2_["Index"]);
               if(_loc3_ == 3 && _loc4_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getRewardCFG4(param1:int) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         for each(_loc2_ in rewardCFGList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Type"]);
               _loc4_ = int(_loc2_["Index"]);
               if(_loc3_ == 4 && _loc4_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getRewardCFG5(param1:int) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         for each(_loc2_ in rewardCFGList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Type"]);
               _loc4_ = int(_loc2_["Index"]);
               if(_loc3_ == 5 && _loc4_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getRewardCFG6(param1:*) : Object
      {
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         for each(_loc4_ in rewardCFGList)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc2_ = int(_loc4_["Type"]);
               _loc3_ = int(_loc4_["Index"]);
               if(_loc2_ == 6 && param1 == _loc3_)
               {
                  return _loc4_;
               }
            }
         }
         return null;
      }
      
      public function checkChargeType(param1:*) : int
      {
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         for each(_loc4_ in rewardCFGList)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc2_ = int(_loc4_["Type"]);
               _loc3_ = int(_loc4_["Index"]);
               if(_loc2_ == 6 && param1 == _loc3_)
               {
                  return int(_loc4_["Cond"]);
               }
            }
         }
         return null;
      }
      
      public function getRewardCFG7() : Object
      {
         var _loc2_:Object = null;
         var _loc1_:int = 0;
         for each(_loc2_ in rewardCFGList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc1_ = int(_loc2_["Type"]);
               if(_loc1_ == 7)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function setSoulIndex(param1:int) : void
      {
         m_selectSoulIndex = param1;
         this.m_panel.updatePage6();
      }
      
      public function getRewardCFG8() : Object
      {
         var _loc2_:Object = null;
         var _loc1_:int = 0;
         for each(_loc2_ in rewardCFGList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc1_ = int(_loc2_["Type"]);
               if(_loc1_ == 8)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function updateLvItemData() : void
      {
         var _loc1_:NPSLvData = null;
         var _loc2_:int = 0;
         m_lvItemList = new Vector.<NPSLvData>();
         _loc2_ = 0;
         while(_loc2_ < 20)
         {
            _loc1_ = new NPSLvData();
            _loc1_.Id = _loc2_ + 1;
            m_lvItemList.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function receiveData(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:int) : void
      {
         m_loginTime = param1;
         m_chargeGold = param2;
         m_activityDay = param3;
         m_signDay = param4;
         m_finishTime = param5;
         m_status = param6;
         m_loginDay = param7;
      }
      
      public function updateNewPlayerSaveReadRedot() : void
      {
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc28_:int = 0;
         var _loc23_:int = 0;
         var _loc29_:int = 0;
         var _loc25_:int = 0;
         var _loc21_:int = 0;
         _loc28_ = 0;
         var _loc18_:int = 0;
         var _loc4_:Object = null;
         var _loc20_:int = 0;
         var _loc3_:Object = null;
         var _loc22_:int = 0;
         var _loc2_:Object = null;
         var _loc30_:int = 0;
         var _loc24_:int = 0;
         var _loc1_:Object = null;
         var _loc26_:int = 0;
         m_redPointTabList = [0,0,0,0,0];
         var _loc5_:int = 0;
         var _loc17_:Array = [];
         _loc28_ = 1;
         while(_loc28_ <= 10)
         {
            if(this.m_signDay >= _loc28_ && this.signList[_loc28_] == 0)
            {
               _loc8_ += 1;
            }
            _loc28_++;
         }
         m_point1 = _loc8_;
         var _loc19_:Array = [];
         _loc23_ = 1;
         while(_loc23_ < 5)
         {
            _loc29_ = this.checkLoginMin(_loc23_);
            if(this.m_loginTime >= this.checkLoginSec(_loc23_) && this.loginList[_loc29_] != 1)
            {
               _loc6_ += 1;
            }
            _loc23_++;
         }
         m_point2 = _loc6_;
         var _loc27_:Array = [];
         _loc25_ = 1;
         while(_loc25_ < 7)
         {
            _loc21_ = this.checkChargeType(int(43 + _loc25_));
            if(this.m_chargeGold >= _loc21_)
            {
               _loc27_.push(_loc21_);
            }
            _loc25_++;
         }
         _loc7_ = int(_loc27_.length);
         if(this.chargeList.length)
         {
            _loc28_ = 1;
            while(_loc28_ <= this.chargeList.length)
            {
               if(this.chargeList[_loc28_] == 1)
               {
                  _loc7_ -= 1;
               }
               _loc28_++;
            }
         }
         m_point3 = _loc7_;
         _loc18_ = 1;
         while(_loc18_ <= 10)
         {
            _loc4_ = this.getRewardCFG4(23 + _loc18_);
            if(this.m_lv >= int(_loc4_["Cond"]))
            {
               _loc11_ += 1;
            }
            _loc18_++;
         }
         _loc11_ -= this.taoYuanArr.length;
         _loc20_ = 1;
         while(_loc20_ <= 10)
         {
            _loc3_ = this.getRewardCFG5(33 + _loc20_);
            if(this.m_totalLotteryCount >= int(_loc3_["Cond"]))
            {
               _loc12_ += 1;
            }
            _loc20_++;
         }
         _loc12_ = _loc12_ - this.lotteryArr.length + this.m_lotteryMaterialCount;
         var _loc14_:int = 0;
         _loc22_ = 0;
         while(_loc22_ < this.taskArr.length)
         {
            _loc2_ = this.getTaskData(this.taskArr[_loc22_][0]);
            if(this.taskArr[_loc22_][1] >= int(_loc2_["Progress"]) && this.taskArr[_loc22_][2] == 0)
            {
               _loc14_ += 1;
               _loc30_ = 1;
               while(_loc30_ < 6)
               {
                  if(int(_loc2_["TaskType"]) == _loc30_)
                  {
                     m_redPointTabList[_loc30_ - 1] += 1;
                  }
                  _loc30_++;
               }
            }
            _loc22_++;
         }
         var _loc13_:int = 0;
         _loc24_ = 1;
         while(_loc24_ <= 5)
         {
            _loc1_ = NewPlayerSaveControl.getInstance().getRewardCFG3(18 + _loc24_);
            if(this.m_progressCount >= int(_loc1_["Cond"]))
            {
               _loc13_ += 1;
            }
            _loc24_++;
         }
         _loc9_ = _loc14_ + _loc13_ - this.proRewardArr.length;
         var _loc16_:int = 0;
         var _loc15_:int = 0;
         _loc26_ = 1;
         while(_loc26_ <= 20)
         {
            if(this.m_lv >= _loc26_)
            {
               _loc16_ += 1;
               if(this.m_isBuy)
               {
                  _loc15_ += 1;
               }
            }
            _loc26_++;
         }
         if(this.m_isBuy)
         {
            _loc10_ = _loc16_ - this.lv1Arr.length + _loc15_ - this.lv2Arr.length;
         }
         else
         {
            _loc10_ = _loc16_ - this.lv1Arr.length;
         }
         _loc5_ = _loc8_ + _loc6_ + _loc7_ + _loc11_ + _loc12_ + _loc9_ + _loc10_;
         if(m_panel)
         {
            m_panel.updateRedPoint(_loc8_ + _loc6_,_loc9_,_loc11_,_loc12_,_loc10_,m_point3);
         }
         SpecialRewardControl.getInstance().updateCount(109,_loc5_);
         TopButtonControl.getInstance().showNewPlayerSaveRoundEffect(_loc5_ > 0);
      }
      
      public function checkLoginMin(param1:*) : int
      {
         if(param1 == 1)
         {
            return 15;
         }
         if(param1 == 2)
         {
            return 30;
         }
         if(param1 == 3)
         {
            return 45;
         }
         if(param1 == 4)
         {
            return 60;
         }
         return undefined;
      }
      
      public function checkLoginSec(param1:*) : Number
      {
         if(param1 == 1)
         {
            return 900;
         }
         if(param1 == 2)
         {
            return 1800;
         }
         if(param1 == 3)
         {
            return 2700;
         }
         if(param1 == 4)
         {
            return 3600;
         }
         return undefined;
      }
   }
}

