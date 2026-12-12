package func.awake
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.specialReward.SpecialRewardControl;
   import net.protocol.awake.AwakeSend;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.DateManage;
   
   public class AwakeData implements ITween
   {
      
      private static var m_instance:AwakeData;
      
      private static const ITEM_NUM:int = 1;
      
      public var index:int = 0;
      
      public var storyBattleId:int = 215201;
      
      public var battleId1:int = 225222;
      
      public var battleId2:int = 290042;
      
      private var m_arrData:Array = [];
      
      private var m_objInfo:Object;
      
      private var m_iMoonNum:int;
      
      private var m_iCompleteProgress:int;
      
      private var m_iStateSecondReward:int;
      
      private var m_iAddTime:int;
      
      private var m_iStartTime:int;
      
      private var m_iAwakeTime:int;
      
      private var m_iThreeRewardState:int;
      
      private var m_iAddTimes:int;
      
      private var m_iEndTime:int;
      
      private var m_arrTime:Array = [" 06:00"," 13:00"," 14:00"," 18:00"];
      
      private var m_arrDes:Array = ["【白天怎么吸收月光，又不是13:00~14:00的日食（使用月亮石可以召唤黑夜）】","【正在吸收月光中…】","【加速吸收月光中…】","【不……不要打扰我睡觉……】"];
      
      private var m_iTotal:int;
      
      public function AwakeData()
      {
         super();
         m_objInfo = Global.g_ResourcesManager.getResXMLObject("propAwakeSunruSecond");
         TweenControl.getInstance().addTween(this);
      }
      
      public static function get instance() : AwakeData
      {
         if(m_instance == null)
         {
            m_instance = new AwakeData();
         }
         return m_instance;
      }
      
      public function onLoginRequestData() : void
      {
         AwakeSend.requestawakeSunRuData();
         AwakeSend.requestawakeSunRuSecondData();
      }
      
      public function getAwakeData(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         m_arrData = [];
         var _loc3_:int = 0;
         while(_loc3_ < 1)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc2_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            m_arrData.push([_loc5_,_loc4_,_loc2_]);
            _loc3_++;
         }
         AwakeControll.instance.onUpdate();
         AwakeControll.instance.onUpdateAwakeWeapon();
         onShowBtnTips();
      }
      
      public function getAwakeDataByIndex(param1:int) : Array
      {
         if(m_arrData.length < param1)
         {
            return [];
         }
         return m_arrData[param1];
      }
      
      public function getAwakeCompleteByIndex(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:Array = AwakeData.instance.getAwakeDataByIndex(param1);
         if(_loc2_ && _loc2_.length >= 2)
         {
            return int(_loc2_[1]);
         }
         return 0;
      }
      
      public function getAwakeFireByIndex(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:Array = AwakeData.instance.getAwakeDataByIndex(param1);
         if(_loc2_ && _loc2_.length >= 2)
         {
            return int(_loc2_[0]);
         }
         return 0;
      }
      
      public function getAwakeRewardByIndex(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:Array = AwakeData.instance.getAwakeDataByIndex(param1);
         if(_loc2_ && _loc2_.length >= 3)
         {
            return int(_loc2_[2]);
         }
         return 0;
      }
      
      public function getBattleLeftEnterTime() : int
      {
         var _loc3_:int = int(GameData.g_comPassList.getPassComCount(AwakeData.instance.battleId1));
         var _loc2_:Array = AdventureModel.getInstance().getDataById(AwakeData.instance.battleId1).countList;
         var _loc1_:int = int(_loc2_[0]);
         if(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3)
         {
            if(_loc2_.length > 1)
            {
               _loc1_ += _loc2_[1];
            }
         }
         return _loc1_ - _loc3_;
      }
      
      public function isComplete() : Boolean
      {
         var _loc1_:int = AwakeData.instance.getAwakeCompleteByIndex(AwakeData.instance.index);
         if(_loc1_ >= 100)
         {
            return true;
         }
         return false;
      }
      
      public function isOpenSec() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:int = AwakeData.instance.getAwakeCompleteByIndex(AwakeData.instance.index);
         if(_loc2_ >= 100)
         {
            _loc1_ = AwakeData.instance.getAwakeRewardByIndex(AwakeData.instance.index);
            if(_loc1_ == 1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getComplete() : int
      {
         return AwakeData.instance.getAwakeCompleteByIndex(AwakeData.instance.index);
      }
      
      public function getCompleteNum() : Number
      {
         return AwakeData.instance.getAwakeCompleteByIndex(AwakeData.instance.index) / 100;
      }
      
      private function onShowBtnTips() : void
      {
         var _loc2_:Boolean = AwakeData.instance.isComplete();
         var _loc3_:int = AwakeData.instance.getAwakeFireByIndex(AwakeData.instance.index);
         var _loc1_:int = 0;
         if(!_loc2_ && _loc3_ > 0)
         {
            _loc1_ = 1;
         }
         else
         {
            _loc1_ = 0;
         }
         SpecialRewardControl.getInstance().updateCount(23,_loc1_);
      }
      
      public function isCanMake() : Boolean
      {
         var _loc2_:Boolean = AwakeData.instance.isComplete();
         var _loc3_:int = AwakeData.instance.getAwakeFireByIndex(AwakeData.instance.index);
         var _loc1_:int = 0;
         if(!_loc2_ && _loc3_ > 0)
         {
            return true;
         }
         return false;
      }
      
      public function getalXMLByID(param1:int) : Object
      {
         var _loc4_:int = 0;
         var _loc2_:* = null;
         for each(var _loc3_:Object in m_objInfo)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_.ID);
               if(_loc4_ == param1)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      public function getKeyByIndex(param1:int, param2:String) : String
      {
         var _loc3_:Object = getalXMLByID(param1);
         if(_loc3_ == null)
         {
            PromptControl.getInstance().debugText("propAwakeSunruSecond数据有问题啊");
            return "";
         }
         return String(_loc3_[param2]);
      }
      
      public function getAwakeSecondData(param1:ByteArray) : void
      {
         m_iMoonNum = ByteArrayUtilsForRead.readUnsignedInt(param1);
         m_iCompleteProgress = ByteArrayUtilsForRead.readUnsignedInt(param1);
         m_iStateSecondReward = ByteArrayUtilsForRead.readUnsignedInt(param1);
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         m_iAddTime = ByteArrayUtilsForRead.readUnsignedInt(param1);
         m_iAddTimes = m_iAddTime + _loc2_;
         m_iStartTime = ByteArrayUtilsForRead.readUnsignedInt(param1);
         m_iAwakeTime = ByteArrayUtilsForRead.readUnsignedInt(param1);
         m_iEndTime = ByteArrayUtilsForRead.readUnsignedInt(param1);
         AwakeControll.instance.onUpdate();
         changeSky();
         if(m_iAddTime > 0 && m_iStartTime == 0)
         {
            AwakeSend.requestawakeWeapon();
         }
      }
      
      public function get endTime() : int
      {
         var _loc1_:int = m_iEndTime;
         var _loc3_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc2_:int = _loc1_ - _loc3_;
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         return _loc2_;
      }
      
      public function get iMoonNum() : int
      {
         return m_iMoonNum;
      }
      
      public function get iCompleteProgress() : int
      {
         var _loc2_:int = 0;
         if(m_iStartTime <= 0)
         {
            return 0;
         }
         var _loc3_:int = AddTime;
         var _loc6_:int = int(getKeyByIndex(1,"SpeedAcc"));
         if(_loc3_)
         {
            _loc2_ = (m_iAddTime - _loc3_) * _loc6_;
         }
         var _loc4_:int = int(getKeyByIndex(1,"SpeedDay"));
         var _loc5_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = (_loc5_ - m_iStartTime) * _loc4_;
         return m_iCompleteProgress + _loc2_ + _loc1_;
      }
      
      public function getAllComplete() : int
      {
         return int(getKeyByIndex(1,"TotalComplete"));
      }
      
      public function get iStateSecondReward() : int
      {
         var _loc2_:int = getAllComplete();
         var _loc1_:int = iCompleteProgress;
         if(_loc1_ >= _loc2_)
         {
            return m_iStateSecondReward;
         }
         return 2;
      }
      
      public function get AddTime() : int
      {
         var _loc1_:int = m_iAddTimes;
         var _loc3_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc2_:int = _loc1_ - _loc3_;
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         return _loc2_;
      }
      
      public function get iAddTime() : int
      {
         var _loc1_:int = hasUseTime();
         var _loc2_:int = m_iAddTime - _loc1_;
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         return _loc2_;
      }
      
      public function getCanUseMoonStoreNum() : int
      {
         var _loc1_:int = AddTime;
         var _loc2_:int = int(getKeyByIndex(1,"AccPer"));
         var _loc3_:int = int(getKeyByIndex(1,"AccMax"));
         return int((_loc3_ - _loc1_) / _loc2_);
      }
      
      private function hasUseTime() : int
      {
         var _loc4_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc3_:int = _loc4_ - m_iStartTime;
         var _loc1_:int = iLeftAwakeTime();
         return _loc1_ > _loc3_ ? _loc3_ : _loc1_;
      }
      
      public function isSleepTime() : int
      {
         var _loc1_:int = int(getKeyByIndex(1,"SleepMax"));
         return int(m_iAwakeTime + _loc1_);
      }
      
      public function isAwake() : Boolean
      {
         var _loc1_:int = isSleepTime();
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc2_ > _loc1_)
         {
            return false;
         }
         return true;
      }
      
      public function iLeftAwakeTime() : int
      {
         var _loc2_:int = isSleepTime();
         var _loc1_:int = _loc2_ - m_iStartTime;
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      public function get iStartTime() : int
      {
         return m_iStartTime;
      }
      
      public function get iAwakeTime() : int
      {
         return m_iAwakeTime;
      }
      
      public function getAwakeWeaponState() : int
      {
         var _loc2_:Boolean = isAwake();
         if(!_loc2_)
         {
            return 0;
         }
         var _loc3_:Boolean = true;
         var _loc1_:int = iAddTime;
         if(_loc3_)
         {
            if(_loc1_ > 0)
            {
               return 1;
            }
            return 0;
         }
         if(_loc1_ > 0)
         {
            return 2;
         }
         return 1;
      }
      
      private function isDayOrNigth() : Boolean
      {
         var _loc1_:Date = DateManage.getInstance().getTime();
         var _loc2_:String = _loc1_.fullYear + "/" + (_loc1_.month + 1) + "/" + _loc1_.date + m_arrTime[0];
         var _loc3_:String = _loc1_.fullYear + "/" + (_loc1_.month + 1) + "/" + _loc1_.date + m_arrTime[1];
         var _loc4_:Boolean = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc2_));
         var _loc5_:Boolean = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc3_));
         if(_loc4_ && !_loc5_)
         {
            return true;
         }
         _loc2_ = _loc1_.fullYear + "/" + (_loc1_.month + 1) + "/" + _loc1_.date + m_arrTime[2];
         _loc3_ = _loc1_.fullYear + "/" + (_loc1_.month + 1) + "/" + _loc1_.date + m_arrTime[3];
         _loc4_ = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc2_));
         _loc5_ = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc3_));
         if(_loc4_ && !_loc5_)
         {
            return true;
         }
         return false;
      }
      
      public function isDayAndNotAddTime() : Boolean
      {
         var _loc1_:int = 0;
         if(isDayOrNigth())
         {
            _loc1_ = iAddTime;
            if(_loc1_ <= 0)
            {
               return true;
            }
         }
         return false;
      }
      
      private function timeComp() : int
      {
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:String = null;
         var _loc9_:int = 0;
         var _loc8_:int = int(getKeyByIndex(1,"SpeedDay"));
         var _loc5_:int = int(getKeyByIndex(1,"SpeedNight"));
         var _loc4_:int = AddTime;
         var _loc7_:int = m_iStartTime + _loc4_;
         var _loc1_:Date = DateManage.getInstance().getTime();
         _loc6_ = 0;
         if(_loc6_ >= 4)
         {
            if(isDayOrNigth())
            {
               _loc2_ = _loc4_ * _loc8_;
            }
            else
            {
               _loc2_ = _loc4_ * _loc5_;
            }
            return _loc2_;
         }
         _loc3_ = _loc1_.fullYear + "/" + (_loc1_.month + 1) + "/" + _loc1_.date + m_arrTime[_loc6_];
         _loc9_ = DateManage.getInstance().getTime().time / 1000;
         if(_loc6_ == 0 || _loc6_ == 2)
         {
            _loc2_ = (_loc9_ - m_iStartTime) * _loc8_ + (_loc7_ - _loc9_) * _loc5_;
         }
         else
         {
            _loc2_ = (_loc9_ - m_iStartTime) * _loc5_ + (_loc7_ - _loc9_) * _loc8_;
         }
         return _loc2_;
      }
      
      public function getAwakeBtnState() : int
      {
         var _loc2_:Boolean = isDayOrNigth();
         var _loc3_:Boolean = isAwake();
         var _loc1_:int = iAddTime;
         if(_loc2_)
         {
            if(_loc1_ > 0)
            {
               if(!_loc3_)
               {
                  return 3;
               }
               return 1;
            }
            return 0;
         }
         if(_loc1_ > 0)
         {
            if(!_loc3_)
            {
               return 3;
            }
            return 2;
         }
         if(!_loc3_)
         {
            return 3;
         }
         return 1;
      }
      
      public function getTipsDes(param1:int = -1) : String
      {
         if(param1 >= 0)
         {
            return m_arrDes[param1];
         }
         var _loc2_:int = AwakeData.instance.getAwakeBtnState();
         return m_arrDes[_loc2_];
      }
      
      private function changeSky() : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("TIME_CHANGE"));
      }
      
      public function isOnMoonDay() : Boolean
      {
         var _loc2_:Boolean = AwakeData.instance.isOpenSec();
         if(!_loc2_)
         {
            return false;
         }
         var _loc3_:Boolean = isDayOrNigth();
         var _loc1_:int = iAddTime;
         if(iStateSecondReward != 2)
         {
            return false;
         }
         if(_loc3_)
         {
            if(_loc1_ > 0)
            {
               return true;
            }
            return false;
         }
         return true;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:Boolean = AwakeData.instance.isOpenSec();
         if(!_loc2_)
         {
            return;
         }
         m_iTotal += param1;
         if(m_iTotal < 5000)
         {
            return;
         }
         m_iTotal = 0;
         if(iStateSecondReward == 0)
         {
            SpecialRewardControl.getInstance().updateCount(23,1);
         }
         else
         {
            SpecialRewardControl.getInstance().updateCount(23,0);
         }
         if(iStateSecondReward != 2)
         {
            return;
         }
      }
      
      public function destroy() : void
      {
      }
      
      public function get iThreeRewardState() : int
      {
         return m_iThreeRewardState;
      }
      
      public function set iThreeRewardState(param1:int) : void
      {
         m_iThreeRewardState = param1;
      }
   }
}

