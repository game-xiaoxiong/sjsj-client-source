package func.fireWork
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.skill.HitTestCampManage;
   import data.GameData;
   import data.propData.PropBaseData;
   import func.ZhouYuActivity.ZhouYuActivitySend;
   import func.chaosDemo.data.CDSend;
   import func.fairyLand.FairyLandSend;
   import func.fireWork.lottery.FireWorkLottery;
   import func.fireWork.lottery.FireWorkLotteryFive;
   import func.signGift.SignGiftSend;
   import func.specialReward.SpecialRewardControl;
   import newFunc.fiveYear.FiverYearSend;
   import newFunc.iceCreamParty.IceCreamPartySend;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class FireWorkControl implements ITween
   {
      
      private static var m_instance:FireWorkControl;
      
      public var statusEndTime:int;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      public var lotteryType:int;
      
      public var lotteryResultList:Array = [];
      
      private var m_enterPanel:FiveYearWalkEnterPanel;
      
      private var m_panel:FireWorkPanel;
      
      private var m_lottery:FireWorkLottery;
      
      private var m_lotteryFive:FireWorkLotteryFive;
      
      public var _count4:int;
      
      private var m_allCount:Array = [0,0,0,0,0,0];
      
      public var m_deltaTime:int = 0;
      
      public var m_materialList:Array = [];
      
      public var m_onlineRewardList:Array = [];
      
      public var m_proRewardList:Array = [];
      
      public var m_taskRewardList:Array = [];
      
      public var m_onlineTime:int;
      
      public var m_allProgress:int;
      
      public var m_soulId1:String;
      
      public var m_soulId2:String;
      
      public var m_soulId3:String;
      
      public var m_endTime:int;
      
      public var m_dispatchReward:int;
      
      public var m_lotteryStoneCount:int;
      
      public var m_stoneState1:int;
      
      public var m_stoneState2:int;
      
      public var m_stoneState3:int;
      
      public var m_lotteryClotheCount:int;
      
      public var m_clotheState:int;
      
      private var g_rewardArr:Array;
      
      public var g_taskArr:Array;
      
      public var g_fireArr:Array;
      
      public var g_qiFuArr:Array;
      
      public function FireWorkControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         this.initTaskConfig();
         this.initFireConfig();
         this.initQiFuConfig();
      }
      
      public static function getInstance() : FireWorkControl
      {
         if(!m_instance)
         {
            m_instance = new FireWorkControl();
         }
         return m_instance;
      }
      
      public function opneEnterPanel() : void
      {
         if(!m_enterPanel)
         {
            m_enterPanel = new FiveYearWalkEnterPanel();
         }
         if(!m_enterPanel.isPopUp)
         {
            m_enterPanel.show();
         }
         FiverYearSend.requestAllData(0);
         FiverYearSend.requestLotteryData();
         FireWorkSend.requestAllData();
         FairyLandSend.requestAllData();
         ZhouYuActivitySend.requestSpecialMallData();
         SignGiftSend.requestAllData();
         IceCreamPartySend.requestMonopolyData();
         CDSend.requestData();
      }
      
      public function updateEnterPanel() : void
      {
         if(m_enterPanel)
         {
            m_enterPanel.update();
         }
      }
      
      public function closeEnterPanel() : void
      {
         if(m_enterPanel && m_enterPanel.isPopUp)
         {
            m_enterPanel.hide();
         }
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new FireWorkPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         FireWorkSend.requestAllData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
         this.updateRedPoint();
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
            m_lottery = new FireWorkLottery();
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
            m_lottery.update();
         }
      }
      
      public function openLotteryFivePanel() : void
      {
         if(!m_lotteryFive)
         {
            m_lotteryFive = new FireWorkLotteryFive();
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
            m_lotteryFive.update();
         }
      }
      
      public function updateRedPoint() : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = this.updateProgressRedPoint();
         var _loc1_:int = this.updateOnlineRedPoint();
         var _loc2_:int = this.updateTaskRedPoint();
         _loc4_ = _loc3_ + _loc1_ + _count4;
         this.updateRedPointShow(_count4,_loc3_ + _loc1_,0,0);
         this.updateRedPointInEnter(1,_loc4_);
      }
      
      private function updateProgressRedPoint() : int
      {
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:int = this.m_allProgress;
         _loc4_ = 0;
         while(_loc4_ < 7)
         {
            _loc2_ = this.getRewardDataById(_loc4_ + 1);
            if(_loc3_ >= int(_loc2_["Value"]))
            {
               _loc1_ += 1;
            }
            _loc4_++;
         }
         return int(_loc1_ - this.m_proRewardList.length);
      }
      
      private function updateOnlineRedPoint() : int
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc1_:Array = this.m_onlineRewardList;
         _loc6_ = 0;
         while(_loc6_ < _loc1_.length)
         {
            if(_loc1_[_loc6_] == 1)
            {
               _loc4_ += 1;
            }
            _loc6_++;
         }
         var _loc3_:Number = this.m_onlineTime + this.m_deltaTime / 1000;
         var _loc10_:int = Math.floor(_loc3_ / 60);
         var _loc5_:Object = this.getRewardDataById(1);
         var _loc8_:String = _loc5_["OnlineTime"];
         var _loc9_:Array = _loc8_.split(",");
         while(_loc7_ < 4)
         {
            if(_loc10_ >= _loc9_[_loc7_])
            {
               _loc2_ += 1;
            }
            _loc7_++;
         }
         return _loc2_ - _loc4_;
      }
      
      private function updateTaskRedPoint() : int
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:Array = this.m_taskRewardList;
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc3_ = this.getTaskDataById(_loc1_[_loc4_][0]);
            if(_loc1_[_loc4_][2] != 1 && _loc1_[_loc4_][1] >= int(_loc3_["Progress"]))
            {
               _loc2_ += 1;
            }
            _loc4_++;
         }
         var _loc5_:int = DateManage.getInstance().getTime().time / 1000;
         if(this.m_soulId1 != 0 && this.m_soulId2 != 0 && this.m_soulId3 != 0 && this.m_endTime <= _loc5_ && this.m_dispatchReward == 0)
         {
            _loc2_ += 1;
         }
         return _loc2_;
      }
      
      private function updateRedPointShow(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(m_panel)
         {
            m_panel.updateRedPoint(param1,param2,param3,param4);
         }
      }
      
      public function updateRedPointInEnter(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(m_enterPanel)
         {
            m_enterPanel.updateRedPoint(param1,param2);
         }
         m_allCount[param1 - 1] = param2;
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            _loc4_ += m_allCount[_loc3_];
            _loc3_++;
         }
         SpecialRewardControl.getInstance().updateCount(129,_loc4_);
      }
      
      public function refresh(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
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
               _loc4_ = Math.floor(m_onlineTime / 60);
               if(_loc4_ >= 30)
               {
                  _loc2_ = false;
               }
               if(this.m_panel && this.m_panel.isPopUp && _loc2_)
               {
                  this.updateRedPoint();
                  this.m_panel.updatePage1();
               }
               _loc3_ = this.m_endTime > 0;
               if(this.m_panel && this.m_panel.isPopUp && _loc3_)
               {
                  this.updateRedPoint();
                  this.m_panel.updatePage2();
               }
            }
         }
      }
      
      public function receiveData(param1:*, param2:*, param3:*, param4:*, param5:*, param6:*, param7:*, param8:*, param9:*, param10:*, param11:*, param12:*, param13:*) : void
      {
         m_onlineTime = param1;
         m_allProgress = param2;
         m_soulId1 = param3;
         m_soulId2 = param4;
         m_soulId3 = param5;
         m_endTime = param6;
         m_dispatchReward = param7;
         m_lotteryStoneCount = param8;
         m_stoneState1 = param9;
         m_stoneState2 = param10;
         m_stoneState3 = param11;
         m_lotteryClotheCount = param12;
         m_clotheState = param13;
         this.updatePanel();
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propFiveYearFireOnlineReward");
         g_rewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_rewardArr.push(_loc2_);
            }
         }
      }
      
      public function getRewardDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_rewardArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_rewardArr)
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
      
      private function initTaskConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propFiveYearFireTask");
         g_taskArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_taskArr.push(_loc2_);
            }
         }
      }
      
      public function getTaskDataById(param1:int) : Object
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
      
      private function initFireConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propFiveYearFireLottery1");
         g_fireArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_fireArr.push(_loc2_);
            }
         }
      }
      
      public function getFireDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_fireArr)
         {
            initFireConfig();
         }
         for each(var _loc2_:Object in g_fireArr)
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
      
      public function getRatioDesc1() : String
      {
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:PropBaseData = null;
         if(!g_fireArr)
         {
            initFireConfig();
         }
         var _loc1_:String = "";
         _loc2_ = 0;
         while(_loc2_ < g_fireArr.length)
         {
            _loc4_ = StringUtil.extractStringToNumberArray(g_fireArr[_loc2_]["RewardList"]);
            _loc3_ = GameData.g_propList.getProp(_loc4_[0]);
            if(_loc3_ != null)
            {
               _loc1_ = _loc1_ + "<font color=\'#00FF00\'>" + _loc2_ + ".</font>" + _loc3_.name + "*" + _loc4_[1] + " :<font color=\'#FFFF00\'> " + g_fireArr[_loc2_]["Ratio"] + "%</font>\n";
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function initQiFuConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propFiveYearFireLottery2");
         g_qiFuArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_qiFuArr.push(_loc2_);
            }
         }
      }
      
      public function getQiFuDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_qiFuArr)
         {
            initQiFuConfig();
         }
         for each(var _loc2_:Object in g_qiFuArr)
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
      
      public function getRatioDesc2() : String
      {
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         var _loc4_:PropBaseData = null;
         var _loc1_:PropBaseData = null;
         if(!g_qiFuArr)
         {
            initQiFuConfig();
         }
         var _loc2_:String = "";
         _loc3_ = 0;
         while(_loc3_ < g_qiFuArr.length)
         {
            _loc5_ = CommonUtils.readRewardArrFromXML(g_qiFuArr[_loc3_]["RewardList"]);
            _loc4_ = _loc5_[0];
            _loc1_ = _loc5_[1];
            if(_loc4_ != null)
            {
               _loc2_ = _loc2_ + "<font color=\'#00FF00\'>" + (_loc3_ + 1) + ".</font>" + _loc4_.name + "*" + _loc4_.curHeapNum + "，" + _loc1_.name + "*" + _loc1_.curHeapNum + ":<font color=\'#FFFF00\'> " + int(Number(g_qiFuArr[_loc3_]["Ratio"])) + "%</font>\n";
            }
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

