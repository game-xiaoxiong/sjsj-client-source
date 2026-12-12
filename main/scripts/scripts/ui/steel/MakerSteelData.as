package ui.steel
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.GameData;
   import uiComponent.ProgressBar.F_progressBar;
   import utils.DateManage;
   
   public class MakerSteelData implements ITween
   {
      
      private static var m_instance:MakerSteelData;
      
      private var m_xmlInfo:Object;
      
      private var m_progressVec:Array = [];
      
      private var m_steelNum:int;
      
      private var m_iHasHammer:int;
      
      private var m_arrStoveWeapon:Array = [];
      
      private var m_arrGetWeaponReward:Array = [];
      
      private var m_UpdateAllTime:int;
      
      private var m_UpdateNowTime:int;
      
      public function MakerSteelData()
      {
         super();
         m_xmlInfo = Global.g_ResourcesManager.getResXMLObject("propMakeWeapon");
         TweenControl.getInstance().addTween(this);
      }
      
      public static function get instance() : MakerSteelData
      {
         if(m_instance == null)
         {
            m_instance = new MakerSteelData();
         }
         return m_instance;
      }
      
      public function get steelNum() : int
      {
         return m_steelNum;
      }
      
      public function set steelNum(param1:int) : void
      {
         m_steelNum = param1;
         SteelController.instance.onUpdatePanel();
      }
      
      public function getHammerNum() : int
      {
         return int(m_steelNum / 2);
      }
      
      public function getPerHammerGold() : int
      {
         return 1000;
      }
      
      public function get iHasHammer() : int
      {
         return m_iHasHammer;
      }
      
      public function set iHasHammer(param1:int) : void
      {
         m_iHasHammer = param1;
         SteelController.instance.onUpdateShowHammerNum();
      }
      
      public function setWeaponData(param1:Array, param2:Array) : void
      {
         m_arrStoveWeapon = param1;
         m_arrGetWeaponReward = param2;
      }
      
      public function getWeaponStateById(param1:int) : int
      {
         var _loc4_:Date = null;
         var _loc5_:Number = NaN;
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc6_:String = getRecoverTime(param1);
         if(_loc6_ != null && _loc6_ != "")
         {
            _loc4_ = DateManage.getInstance().getDateByStr(_loc6_);
            _loc5_ = _loc4_.getTime();
            _loc3_ = int(DateManage.getInstance().getPassedDayByTime(_loc5_));
            if(_loc3_ < 0)
            {
               return 1;
            }
            if(_loc3_ == 0)
            {
               if(DateManage.getInstance().getPassedMinSecByTime(_loc5_) < 0)
               {
                  return 1;
               }
               for each(_loc2_ in m_arrGetWeaponReward)
               {
                  if(_loc2_[0] == param1)
                  {
                     if(_loc2_[1] > 0)
                     {
                        return 3;
                     }
                  }
               }
               return 2;
            }
            for each(_loc2_ in m_arrGetWeaponReward)
            {
               if(_loc2_[0] == param1)
               {
                  if(_loc2_[1] > 0)
                  {
                     return 3;
                  }
               }
            }
            if(!isStoveWeapon(param1))
            {
               return 3;
            }
            return 4;
         }
         return 3;
      }
      
      public function isRecoveDay(param1:int) : int
      {
         var _loc3_:Date = null;
         var _loc4_:Number = NaN;
         var _loc2_:int = 0;
         var _loc5_:String = getRecoverTime(param1);
         if(_loc5_ != null && _loc5_ != "")
         {
            _loc3_ = DateManage.getInstance().getDateByStr(_loc5_);
            _loc4_ = _loc3_.getTime();
            return int(DateManage.getInstance().getPassedDayByTime(_loc4_));
         }
         return 1;
      }
      
      public function isStoveWeapon(param1:int) : Boolean
      {
         var _loc2_:Array = null;
         for each(_loc2_ in m_arrStoveWeapon)
         {
            if(_loc2_[0] == param1)
            {
               if(_loc2_[1] > 0)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      private function getRecoverTime(param1:int) : String
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         for each(var _loc2_:Object in m_xmlInfo)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_.Id);
               if(_loc3_ == param1)
               {
                  _loc4_ = String(_loc2_.recoverTime);
               }
            }
         }
         return _loc4_;
      }
      
      public function isHammerBefore(param1:int) : Boolean
      {
         var _loc2_:Array = null;
         for each(_loc2_ in m_arrGetWeaponReward)
         {
            if(_loc2_[0] == param1)
            {
               if(_loc2_[1] > 0)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function getNotRewardTips(param1:int) : String
      {
         return getXMLStr(param1,"noRewardTip");
      }
      
      public function getRewardTips(param1:int) : String
      {
         var _loc2_:String = getXMLStr(param1,"rewardTip");
         return _loc2_.replace("XXX",GameData.me.name);
      }
      
      public function getRewardIds(param1:int) : String
      {
         return getXMLStr(param1,"recoverReward");
      }
      
      public function getRecoverNum(param1:int) : int
      {
         return int(getXMLStr(param1,"recoverNum"));
      }
      
      private function getXMLStr(param1:int, param2:String) : String
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         for each(var _loc3_:Object in m_xmlInfo)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_.Id);
               if(_loc4_ == param1)
               {
                  _loc5_ = String(_loc3_[param2]);
               }
            }
         }
         return _loc5_;
      }
      
      public function addProgress(param1:int, param2:F_progressBar) : void
      {
         var _loc3_:Array = null;
         for each(_loc3_ in m_progressVec)
         {
            if(_loc3_[0] == param1)
            {
               return;
            }
         }
         _loc3_ = [];
         _loc3_[0] = param1;
         _loc3_[1] = param2;
         m_progressVec.push(_loc3_);
      }
      
      public function removeProgress(param1:int) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_progressVec.length)
         {
            _loc3_ = m_progressVec[_loc2_];
            if(_loc3_[0] == param1)
            {
               m_progressVec[_loc2_] = m_progressVec[m_progressVec.length - 1];
               m_progressVec.length -= 1;
            }
            _loc2_++;
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:F_progressBar = null;
         m_UpdateNowTime += param1;
         if(m_UpdateNowTime < m_UpdateAllTime)
         {
            return;
         }
         m_UpdateNowTime = 0;
         m_UpdateAllTime = Math.random() * 5000 + 1000;
         for each(_loc4_ in m_progressVec)
         {
            _loc3_ = int(_loc4_[0]);
            _loc2_ = _loc4_[1];
            _loc2_.nowValue = getNowProgress(_loc3_);
         }
      }
      
      public function destroy() : void
      {
      }
      
      private function getNowProgress(param1:int) : int
      {
         var _loc13_:Array = null;
         var _loc12_:String = null;
         var _loc10_:String = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:Number = NaN;
         var _loc11_:String = getXMLStr(param1,"progTime");
         var _loc7_:Array = _loc11_.split(/;/);
         var _loc9_:Date = DateManage.getInstance().getTime();
         var _loc2_:String = _loc9_.fullYear + "/" + (_loc9_.month + 1) + "/" + _loc9_.date;
         var _loc6_:Number = 0;
         var _loc4_:Number = 0;
         for each(var _loc14_:String in _loc7_)
         {
            _loc13_ = _loc14_.split(/,/);
            _loc12_ = _loc13_[0];
            _loc10_ = _loc13_[1];
            _loc6_ = _loc4_;
            _loc4_ = Number(DateManage.getInstance().getDateByStr(_loc2_ + " " + _loc12_).getTime());
            _loc5_ = int(DateManage.getInstance().getPassedMinSecByTime(_loc4_));
            if(_loc5_ <= 0)
            {
               _loc8_ = _loc5_ / (_loc6_ - _loc4_);
               _loc3_ += int((int(_loc10_) - _loc3_) * (1 - _loc8_));
               break;
            }
            _loc3_ = int(_loc10_);
         }
         return _loc3_;
      }
      
      public function getWeaponGCDDayById(param1:int) : int
      {
         var _loc4_:Date = null;
         var _loc5_:Number = NaN;
         var _loc3_:int = 0;
         var _loc2_:* = null;
         var _loc6_:String = getRecoverTime(param1);
         if(_loc6_ != null && _loc6_ != "")
         {
            _loc4_ = DateManage.getInstance().getDateByStr(_loc6_);
            _loc5_ = _loc4_.getTime();
            return int(DateManage.getInstance().getPassedDayByTime(_loc5_));
         }
         return 1;
      }
   }
}

