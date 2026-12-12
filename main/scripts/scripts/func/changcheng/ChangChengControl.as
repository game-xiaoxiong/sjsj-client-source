package func.changcheng
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.propData.PropBaseData;
   import func.specialReward.SpecialRewardControl;
   import utils.DateManage;
   
   public class ChangChengControl implements ITween
   {
      
      private static var m_instance:ChangChengControl;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      private var m_panel:ChangChengPanel;
      
      private var m_letterPanel:PeaceLetter;
      
      private var m_minList:Array = [5,10,20,30];
      
      public var m_onlineTime:int;
      
      public var m_gongxunNum:int;
      
      public var m_donatedNum:int;
      
      public var m_progress:int;
      
      public var m_onlineRewardList:Array = [];
      
      public var m_proRewardList:Array = [];
      
      public var m_birdInfoList:Array = [];
      
      private var loginList:Array = [0,0,0,0];
      
      public var m_signDay:int;
      
      public var m_isCanBuQian:int;
      
      public var m_signList:Array;
      
      public var eggList:Array = [0,0,0];
      
      public var m_deltaTime:int = 0;
      
      private var g_rewardArr:Array;
      
      public var g_lArr:Array;
      
      private var _old:int = -1;
      
      public var _new:String = "";
      
      public function ChangChengControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         this.initConfigLetter();
      }
      
      public static function getInstance() : ChangChengControl
      {
         if(!m_instance)
         {
            m_instance = new ChangChengControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new ChangChengPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         ChangChengSend.requestAllData();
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
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function openLetterPanel(param1:int, param2:int) : void
      {
         if(!m_letterPanel)
         {
            m_letterPanel = new PeaceLetter();
         }
         if(!m_letterPanel.isPopUp)
         {
            m_letterPanel.show();
         }
         m_letterPanel.setData(param1,param2);
      }
      
      public function updateLetterPanel() : void
      {
         if(m_letterPanel)
         {
            m_letterPanel.update();
         }
      }
      
      public function closeLetterPanel() : void
      {
         if(m_letterPanel && m_letterPanel.isPopUp)
         {
            m_letterPanel.hide();
         }
      }
      
      public function updateDetailTips(param1:int, param2:Boolean, param3:PropBaseData) : void
      {
         m_panel.updateDetailTips(param1,param2,param3);
      }
      
      public function updateRedPointShow(param1:int, param2:int) : void
      {
         if(m_panel)
         {
            m_panel.updateRedPoint(param1,param2);
         }
      }
      
      public function updateRedPoint() : void
      {
         var _loc6_:int = 0;
         var _loc1_:Object = this.getRewardDataById(1);
         var _loc8_:String = _loc1_["OnlineTime"];
         _loc6_ = 0;
         while(_loc6_ < 4)
         {
            m_minList[_loc6_] = _loc8_.split(",")[_loc6_];
            _loc6_++;
         }
         var _loc7_:int = 0;
         var _loc4_:int = this.updateProgressRedPoint();
         var _loc2_:int = this.updateOnlineRedPoint();
         var _loc3_:int = this.updateBirdEggRedPoint();
         var _loc5_:int = this.m_signDay - this.m_signList.length;
         _loc7_ = _loc4_ + _loc2_ + _loc5_;
         SpecialRewardControl.getInstance().updateCount(125,_loc7_);
         this.updateRedPointShow(_loc5_,_loc4_ + _loc2_);
      }
      
      private function updateProgressRedPoint() : int
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.g_rewardArr.length)
         {
            _loc2_ = g_rewardArr;
            if(this.m_progress >= int(_loc2_[_loc3_]["Value"]))
            {
               _loc1_ += 1;
            }
            _loc3_++;
         }
         return int(_loc1_ - this.m_proRewardList.length);
      }
      
      private function updateOnlineRedPoint() : int
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         _loc6_ = 0;
         var _loc4_:Array = this.m_onlineRewardList;
         var _loc1_:Number = this.m_onlineTime;
         var _loc5_:int = Math.floor(_loc1_ / 60 / 60 % 24);
         var _loc7_:int = Math.floor(_loc1_ / 60 % 60);
         var _loc2_:int = 0;
         if(_loc5_ < 1)
         {
            _loc3_ = _loc7_;
         }
         else
         {
            _loc3_ = _loc5_ * 60 + _loc7_;
         }
         if(_loc4_.length > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < 4)
            {
               if(_loc3_ >= m_minList[_loc6_])
               {
                  _loc2_ += 1;
               }
               _loc6_++;
            }
            if(_loc2_ - this.m_onlineRewardList.length >= 0)
            {
               _loc2_ -= this.m_onlineRewardList.length;
            }
         }
         else
         {
            _loc6_ = 0;
            while(_loc6_ < 4)
            {
               if(_loc3_ >= m_minList[_loc6_])
               {
                  _loc2_ += 1;
               }
               _loc6_++;
            }
         }
         return _loc2_;
      }
      
      private function updateBirdEggRedPoint() : int
      {
         var _loc4_:int = 0;
         var _loc2_:Number = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = 0;
         var _loc3_:Array = this.m_birdInfoList;
         if(_loc3_.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < 3)
            {
               if(_loc3_[_loc4_][1] == 1 && _loc2_ >= Number(_loc3_[_loc4_][2]))
               {
                  _loc1_ += 1;
               }
               _loc4_++;
            }
         }
         return _loc1_;
      }
      
      private function isCanGetMoreOnlineReward() : Boolean
      {
         var _loc1_:int = 0;
         if(this.m_onlineRewardList != null)
         {
            _loc1_ = 0;
            while(_loc1_ < this.m_onlineRewardList.length)
            {
               if(m_onlineRewardList[_loc1_] == 1)
               {
                  loginList[0] == 1;
               }
               if(m_onlineRewardList[_loc1_] == 2)
               {
                  loginList[1] == 1;
               }
               if(m_onlineRewardList[_loc1_] == 3)
               {
                  loginList[2] == 1;
               }
               if(m_onlineRewardList[_loc1_] == 4)
               {
                  loginList[3] == 1;
               }
               _loc1_++;
            }
            if(this.m_onlineRewardList.length >= 4)
            {
               return false;
            }
         }
         return true;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = this.m_onlineTime * 1000;
         if(this.isCanGetMoreOnlineReward() && _loc4_ <= 1800000)
         {
            m_deltaTime += param1;
            frameCount = frameCount + 1;
            frameTime += 33;
            if(frameTime >= 1000 || !needWait)
            {
               frameTime = 0;
               if(m_deltaTime >= 1000)
               {
                  if(this.loginList[0] == 0 && _loc4_ < 300000)
                  {
                     _loc3_ = 300000;
                  }
                  if(this.loginList[1] == 0 && _loc4_ >= 300000 && _loc4_ < 600000)
                  {
                     _loc3_ = 600000;
                  }
                  if(this.loginList[2] == 0 && _loc4_ >= 600000 && _loc4_ < 900000)
                  {
                     _loc3_ = 1200000;
                  }
                  if(this.loginList[3] == 0 && _loc4_ >= 900000 && _loc4_ < 1800000)
                  {
                     _loc3_ = 1800000;
                  }
                  _loc2_ = _loc3_ - _loc4_;
                  trace("ChangCheng LeftSec：" + _loc2_ + "   DELTATIME:" + m_deltaTime);
                  if(_loc2_ - m_deltaTime <= 0)
                  {
                     ChangChengSend.requestAllData();
                  }
                  this.updatePanel();
               }
            }
         }
         else
         {
            this.updatePanel();
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propChangcheng");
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
      
      private function initConfigLetter() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propChangchengGezi");
         g_lArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_lArr.push(_loc2_);
            }
         }
      }
      
      public function getLetterById(param1:int) : String
      {
         var _loc3_:int = 0;
         if(!g_lArr)
         {
            initConfigLetter();
         }
         for each(var _loc2_:Object in g_lArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_["Str"];
               }
            }
         }
         return "";
      }
      
      public function getLetterRewardById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_lArr)
         {
            initConfigLetter();
         }
         for each(var _loc2_:Object in g_lArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(_loc3_ == 1)
               {
                  return _loc2_["EggReward" + param1];
               }
            }
         }
         return null;
      }
      
      public function randomId() : void
      {
         _new = "";
         var _loc1_:int = Math.ceil(Math.random() * g_lArr.length);
         if(_old == _loc1_)
         {
            while(_old == _loc1_)
            {
               _loc1_ = Math.ceil(Math.random() * g_lArr.length);
            }
         }
         _old = _loc1_;
         _new = this.getLetterById(_loc1_);
         this.updateLetterPanel();
      }
   }
}

