package func.drawlots
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.skill.HitTestCampManage;
   import data.propData.PropBaseData;
   import func.ZhouYuActivity.ZhouYuActivityControl;
   import func.specialReward.SpecialRewardControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.DateManage;
   
   public class DrawLotsControl implements ITween
   {
      
      private static var m_instance:DrawLotsControl;
      
      public var statusEndTime:int;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      private var m_panel:DrawLotsPanel;
      
      private var m_lotPanel:LotPanel;
      
      public var m_redPointLotteryReward:int;
      
      private var COUNT:Array = [3,6,9,12];
      
      public var m_taskList:Array = [];
      
      public var m_pingtuList:Array = [];
      
      public var m_areaList:Array = [];
      
      public var m_lotteryList:Array = [];
      
      public var m_totalLotteryCount:int;
      
      public var m_leftLotteryCount:int;
      
      public var m_time:int;
      
      public var m_collectState:int;
      
      private var g_lotteryRewardArr:Array;
      
      private var g_areaRewardArr:Array;
      
      private var g_taskRewardArr:Array;
      
      private var _oldCategory:int = -1;
      
      private var _oldDesc:int = -1;
      
      private var m_deltaTime:int = 0;
      
      public function DrawLotsControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         this.initAreaConfig();
         this.initTaskConfig();
      }
      
      public static function getInstance() : DrawLotsControl
      {
         if(!m_instance)
         {
            m_instance = new DrawLotsControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new DrawLotsPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         DrawLotsSend.requestAllData();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
         this.updateRedPoint();
      }
      
      public function closePanel() : void
      {
         if(m_panel)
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
      
      public function openLotPanel(param1:Array) : void
      {
         if(!m_lotPanel)
         {
            m_lotPanel = new LotPanel();
         }
         m_lotPanel.setData(param1);
         if(!m_lotPanel.isPopUp)
         {
            m_lotPanel.show();
         }
      }
      
      public function Animation(param1:int) : void
      {
         if(m_panel)
         {
            m_panel.Animation(param1);
         }
      }
      
      public function updateRedPoint() : void
      {
         var _loc12_:int = 0;
         var _loc14_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:Object = null;
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:int = 1;
         var _loc17_:int = 0;
         var _loc19_:int = 0;
         if(this.m_leftLotteryCount > 0)
         {
            _loc17_ = 1;
         }
         _loc12_ = 0;
         while(_loc12_ < 4)
         {
            if(COUNT[_loc12_] <= this.m_totalLotteryCount)
            {
               _loc19_ += 1;
            }
            _loc12_++;
         }
         var _loc21_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc4_:int = this.m_time - _loc21_;
         if(_loc4_ > 0)
         {
            _loc3_ = _loc19_ - this.m_lotteryList.length;
         }
         else
         {
            _loc3_ = _loc17_ + (_loc19_ - this.m_lotteryList.length);
         }
         m_redPointLotteryReward = _loc19_ - this.m_lotteryList.length;
         var _loc18_:int = 0;
         var _loc15_:int = 0;
         var _loc20_:Array = this.m_areaList;
         _loc14_ = 0;
         while(_loc14_ < 6)
         {
            if(this.ifAreaCanGetReward(_loc14_ + 1))
            {
               _loc18_ += 1;
            }
            _loc14_++;
         }
         _loc18_ -= _loc20_.length;
         var _loc13_:Array = this.m_taskList;
         if(_loc13_.length > 0)
         {
            _loc9_ = 0;
            while(_loc9_ < 4)
            {
               _loc2_ = this.getTaskDataById(_loc9_ + 1);
               _loc11_ = 0;
               while(_loc11_ < _loc13_.length)
               {
                  if(_loc13_[_loc11_][0] == int(_loc2_["SN"]) && _loc13_[_loc11_][1] >= int(_loc2_["Progress"]) && _loc13_[_loc11_][2] == 0)
                  {
                     _loc15_ += 1;
                  }
                  _loc11_++;
               }
               _loc9_++;
            }
         }
         if(this.m_collectState == 1)
         {
            _loc1_ = _loc18_;
         }
         else
         {
            _loc1_ = _loc18_ + _loc15_;
         }
         var _loc6_:Array = ZhouYuActivityControl.getInstance().m_discountList;
         var _loc16_:Object = TopButtonControl.getInstance().getActitiyDataByActId(87);
         var _loc7_:Array = String(_loc16_["Param1"]).split(",");
         if(_loc6_)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               if(_loc6_[_loc8_][0] == _loc7_[0])
               {
                  _loc5_ = 0;
               }
               _loc8_++;
            }
         }
         if(m_panel)
         {
            m_panel.updateRedPoint(_loc3_,_loc1_,_loc5_,_loc18_);
         }
         var _loc10_:int = _loc3_ + _loc1_ + _loc5_;
         SpecialRewardControl.getInstance().updateCount(130,_loc10_);
      }
      
      public function receiveData(param1:int, param2:int, param3:int, param4:int) : void
      {
         m_totalLotteryCount = param1;
         m_leftLotteryCount = param2;
         m_time = param3;
         m_collectState = param4;
         this.update();
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDrawLotsLottery");
         g_lotteryRewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_lotteryRewardArr.push(_loc2_);
            }
         }
      }
      
      public function getLotteryRewardDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_lotteryRewardArr)
         {
            initConfig();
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
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         var _loc4_:PropBaseData = null;
         var _loc1_:PropBaseData = null;
         if(!g_lotteryRewardArr)
         {
            initConfig();
         }
         var _loc2_:String = "";
         _loc3_ = 0;
         while(_loc3_ < g_lotteryRewardArr.length)
         {
            _loc5_ = CommonUtils.readRewardArrFromXML(g_lotteryRewardArr[_loc3_]["Reward"]);
            _loc4_ = _loc5_[0];
            _loc1_ = _loc5_[1];
            if(_loc4_ != null && _loc1_ != null)
            {
               _loc2_ = _loc2_ + "<font color=\'#00FF00\'>" + (_loc3_ + 1) + ".</font>" + _loc4_.name + "*" + _loc4_.curHeapNum + "，" + _loc1_.name + "*" + _loc1_.curHeapNum + ":<font color=\'#FFFF00\'> " + int(Number(g_lotteryRewardArr[_loc3_]["Ratio"])) + "%</font>\n";
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      private function initAreaConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDrawLotsArea");
         g_areaRewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_areaRewardArr.push(_loc2_);
            }
         }
      }
      
      public function getAreaRewardDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_areaRewardArr)
         {
            initAreaConfig();
         }
         for each(var _loc2_:Object in g_areaRewardArr)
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
      
      private function ifAreaCanGetReward(param1:int) : Boolean
      {
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc2_:Object = this.getAreaRewardDataById(param1);
         var _loc3_:Array = String(_loc2_["Area"]).split(",");
         var _loc4_:int = 0;
         var _loc5_:Boolean = false;
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc7_ = this.m_pingtuList;
            param1 = int(_loc3_[_loc6_]);
            if(_loc7_[param1 - 1] == 1)
            {
               _loc4_ += 1;
            }
            _loc6_++;
         }
         return _loc4_ == _loc3_.length;
      }
      
      private function initTaskConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDrawLotsTask");
         g_taskRewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_taskRewardArr.push(_loc2_);
            }
         }
      }
      
      public function getTaskDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_taskRewardArr)
         {
            initTaskConfig();
         }
         for each(var _loc2_:Object in g_taskRewardArr)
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
      
      public function randomLotCategoryId() : int
      {
         var _loc1_:int = Math.ceil(Math.random() * 4);
         if(_oldCategory == _loc1_)
         {
            while(_oldCategory == _loc1_)
            {
               _loc1_ = Math.ceil(Math.random() * 4);
            }
         }
         _oldCategory = _loc1_;
         return _loc1_;
      }
      
      public function randomLotDescId() : int
      {
         var _loc1_:int = Math.ceil(Math.random() * 4);
         if(_oldDesc == _loc1_)
         {
            while(_oldDesc == _loc1_)
            {
               _loc1_ = Math.ceil(Math.random() * 4);
            }
         }
         _oldDesc = _loc1_;
         return _loc1_;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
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
               _loc3_ = DateManage.getInstance().getTime().time / 1000;
               _loc2_ = this.m_time - _loc3_;
               if(this.m_panel && this.m_panel.isPopUp && _loc2_ >= 0)
               {
                  this.m_panel.updatePage1();
               }
               if(this.m_panel && this.m_panel.isPopUp)
               {
                  this.updateRedPoint();
               }
               m_deltaTime = 0;
            }
         }
      }
   }
}

