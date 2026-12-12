package func.taoYuanFuLi
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.skill.HitTestCampManage;
   import func.specialReward.SpecialRewardControl;
   import ui.topButton.TopButtonControl;
   import utils.DateManage;
   
   public class TaoYuanFuLiControl implements ITween
   {
      
      private static var m_instance:TaoYuanFuLiControl;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      public var noUpdate:Boolean = false;
      
      private var m_panel:TaoYuanFuLiPanel;
      
      private var loginList:Array = [0,0,0,0];
      
      public var m_deltaTime:int = 0;
      
      private var m_buyPanel:BuyPanel;
      
      private var m_minList:Array = [15,30,45,60];
      
      public var m_dayIndex:int;
      
      public var m_onlineType:int;
      
      public var m_onlineTime:int;
      
      public var m_onlineArray:Array;
      
      public var m_dayArray:Array;
      
      public var m_buyCard:int;
      
      public var m_isRetro:int;
      
      public var m_startTime:int;
      
      public var m_endTime:int;
      
      public var m_onlineEnd:int;
      
      public var m_show:int;
      
      private var g_onlineRewardArr:Array;
      
      private var g_dayRewardArr:Array;
      
      public function TaoYuanFuLiControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         this.initDayRewardConfig();
      }
      
      public static function getInstance() : TaoYuanFuLiControl
      {
         if(!m_instance)
         {
            m_instance = new TaoYuanFuLiControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new TaoYuanFuLiPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         TaoYuanFuLiSend.requestData(1);
      }
      
      public function update() : void
      {
         this.m_deltaTime = 0;
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      private function isCanGetMoreOnlineReward() : Boolean
      {
         var _loc1_:int = 0;
         if(this.m_onlineArray != null)
         {
            _loc1_ = 0;
            while(_loc1_ < this.m_onlineArray.length)
            {
               if(m_onlineArray[_loc1_] == 15)
               {
                  loginList[0] == 1;
               }
               if(m_onlineArray[_loc1_] == 30)
               {
                  loginList[1] == 1;
               }
               if(m_onlineArray[_loc1_] == 45)
               {
                  loginList[2] == 1;
               }
               if(m_onlineArray[_loc1_] == 60)
               {
                  loginList[3] == 1;
               }
               _loc1_++;
            }
            if(this.m_onlineArray.length >= 4)
            {
               return false;
            }
         }
         return true;
      }
      
      public function refresh(param1:int) : void
      {
         if(noUpdate)
         {
            return;
         }
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = this.m_onlineTime * 1000;
         if(this.isCanGetMoreOnlineReward() && _loc4_ <= 3600000)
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
                  if(this.loginList[0] == 0 && _loc4_ < 900000)
                  {
                     _loc3_ = 900000;
                  }
                  if(this.loginList[1] == 0 && _loc4_ >= 900000 && _loc4_ < 1800000)
                  {
                     _loc3_ = 1800000;
                  }
                  if(this.loginList[2] == 0 && _loc4_ >= 1800000 && _loc4_ < 2700000)
                  {
                     _loc3_ = 2700000;
                  }
                  if(this.loginList[3] == 0 && _loc4_ >= 2700000 && _loc4_ < 3600000)
                  {
                     _loc3_ = 3600000;
                  }
                  _loc2_ = _loc3_ - _loc4_;
                  if(_loc2_ - m_deltaTime <= 0)
                  {
                     TaoYuanFuLiSend.requestData(1);
                  }
                  if(this.m_panel && this.m_panel.isPopUp)
                  {
                     this.m_panel.refreshTime();
                  }
               }
            }
         }
      }
      
      public function openBuyPanel() : void
      {
         if(!m_buyPanel)
         {
            m_buyPanel = new BuyPanel();
         }
         if(!m_buyPanel.isPopUp)
         {
            m_buyPanel.show();
         }
      }
      
      public function closeBuyPanel() : void
      {
         if(m_buyPanel && m_buyPanel.isPopUp)
         {
            m_buyPanel.hide();
         }
      }
      
      public function updateRedPoint() : void
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Array = this.m_dayArray;
         if(_loc2_ != null)
         {
            _loc1_ = this.m_dayIndex - _loc2_.length;
         }
         if(this.m_onlineEnd)
         {
            _loc3_ = _loc1_;
         }
         else
         {
            _loc3_ = _loc1_ + this.updateOnlineRedPoint();
         }
         SpecialRewardControl.getInstance().updateCount(122,_loc3_);
         TopButtonControl.getInstance().showTaoYuanFuLiRoundEffect(this.m_show > 0);
      }
      
      private function updateOnlineRedPoint() : int
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         _loc6_ = 0;
         if(this.checkDateOut())
         {
            return 0;
         }
         var _loc4_:Array = this.m_onlineArray;
         var _loc2_:Number = m_onlineTime;
         var _loc5_:int = Math.floor(_loc2_ / 60 / 60 % 24);
         var _loc7_:int = Math.floor(_loc2_ / 60 % 60);
         if(_loc5_ < 1)
         {
            _loc3_ = _loc7_;
         }
         else
         {
            _loc3_ = _loc5_ * 60 + _loc7_;
         }
         if(_loc4_ != null)
         {
            _loc6_ = 0;
            while(_loc6_ < 4)
            {
               if(_loc3_ >= m_minList[_loc6_])
               {
                  _loc1_ += 1;
               }
               _loc6_++;
            }
            if(_loc1_ - this.m_onlineArray.length >= 0)
            {
               _loc1_ -= this.m_onlineArray.length;
            }
         }
         else
         {
            _loc6_ = 0;
            while(_loc6_ < 4)
            {
               if(_loc3_ >= m_minList[_loc6_])
               {
                  _loc1_ += 1;
               }
               _loc6_++;
            }
         }
         return _loc1_;
      }
      
      public function checkDateOut() : Boolean
      {
         var _loc1_:Date = DateManage.getInstance().getCheckedNowTime();
         var _loc2_:int = _loc1_.time / 1000;
         if(_loc2_ >= this.m_endTime)
         {
            return true;
         }
         return false;
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propTaoyuanBenefitOnline");
         g_onlineRewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_onlineRewardArr.push(_loc2_);
            }
         }
      }
      
      public function getOnlineReward(param1:int, param2:int) : Object
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         if(!g_onlineRewardArr)
         {
            initConfig();
         }
         for each(var _loc4_:Object in g_onlineRewardArr)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc5_ = int(_loc4_["Time"]);
               _loc3_ = int(_loc4_["Type"]);
               if(param1 == _loc5_ && param2 == _loc3_)
               {
                  return _loc4_;
               }
            }
         }
         return null;
      }
      
      private function initDayRewardConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propTaoyuanBenefitDay");
         g_dayRewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_dayRewardArr.push(_loc2_);
            }
         }
      }
      
      public function getDayReward(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_dayRewardArr)
         {
            initDayRewardConfig();
         }
         for each(var _loc2_:Object in g_dayRewardArr)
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
      
      public function getSoulStone() : Object
      {
         var _loc2_:int = 0;
         if(!g_dayRewardArr)
         {
            initDayRewardConfig();
         }
         for each(var _loc1_:Object in g_dayRewardArr)
         {
            if(_loc1_ && !(_loc1_ is String))
            {
               _loc2_ = int(_loc1_["Id"]);
               if(_loc2_ == 21)
               {
                  return _loc1_;
               }
            }
         }
         return null;
      }
   }
}

