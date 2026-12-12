package func.springsignin
{
   import cfg.Global;
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import data.propData.PropBaseData;
   import func.mallActivity.MallActivityControl;
   import func.specialReward.SpecialRewardControl;
   import net.protocol.springsignin.SpringSignInSend;
   import utils.DateManage;
   
   public class SpringSignInData
   {
      
      private static var m_instance:SpringSignInData;
      
      private var m_objInfo:Object;
      
      private var m_objGoldTask:Object;
      
      private var m_iSignInAllDay:int;
      
      private var m_iTime:int;
      
      private var m_arrSignInState:Array;
      
      private var m_iGoldUseNum:int;
      
      private var m_iRound:int;
      
      private var m_arrRewarded:Array = [];
      
      private var m_iHunJieIndex:int;
      
      public function SpringSignInData()
      {
         super();
         m_objInfo = Global.g_ResourcesManager.getResXMLObject("propSignReward");
         m_objGoldTask = Global.g_ResourcesManager.getResXMLObject("propMallActivity");
      }
      
      public static function get instance() : SpringSignInData
      {
         if(m_instance == null)
         {
            m_instance = new SpringSignInData();
         }
         return m_instance;
      }
      
      public function getDayInfoByDay(param1:int) : Object
      {
         var _loc3_:int = 0;
         for each(var _loc2_:Object in m_objInfo)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_.SignCount);
               if(_loc3_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function get arrSignInState() : Array
      {
         return m_arrSignInState;
      }
      
      public function get iSignInAllDay() : int
      {
         return m_iSignInAllDay;
      }
      
      public function canGetReward() : int
      {
         var _loc1_:int = 0;
         if(m_arrSignInState != null && m_iSignInAllDay < m_arrSignInState.length)
         {
            return int(m_arrSignInState[m_iSignInAllDay]);
         }
         return 0;
      }
      
      public function setSignInData(param1:int, param2:int, param3:Array) : void
      {
         m_iSignInAllDay = param1;
         m_iTime = param2;
         m_arrSignInState = param3;
         onSetSignIn();
         isShowSignIn();
      }
      
      public function isCanGetRewardByIndex(param1:int) : int
      {
         var _loc2_:int = 0;
         if(m_arrSignInState != null && param1 < m_arrSignInState.length)
         {
            _loc2_ = int(m_arrSignInState[param1]);
         }
         return _loc2_;
      }
      
      private function isShowSignIn() : void
      {
         if(onSignInToday())
         {
            SpecialRewardControl.getInstance().updateCount(17,0);
         }
         else
         {
            SpecialRewardControl.getInstance().updateCount(17,1);
         }
      }
      
      private function onSetSignIn() : void
      {
         var _loc2_:int = int(DateManage.getInstance().getTime().getDate());
         var _loc1_:int = new Date(m_iTime * 1000).getDate();
         if(_loc2_ != _loc1_)
         {
            SpringSignInSend.sendHandleRequest("set",m_iSignInAllDay + 1);
         }
      }
      
      private function onGetSignInreward() : void
      {
         var _loc1_:int = 0;
         if(m_arrSignInState != null && m_iSignInAllDay < m_arrSignInState.length)
         {
            _loc1_ = int(m_arrSignInState[m_iSignInAllDay]);
            if(_loc1_ == 1)
            {
               SpringSignInSend.sendHandleRequest("get",m_iSignInAllDay);
            }
         }
      }
      
      public function onSignInToday() : Boolean
      {
         var _loc2_:int = int(DateManage.getInstance().getTime().getDate());
         var _loc1_:int = new Date(m_iTime * 1000).getDate();
         if(m_iTime == 0)
         {
            _loc1_ = 0;
         }
         if(_loc2_ != _loc1_)
         {
            return false;
         }
         return true;
      }
      
      public function onResetSignIn() : void
      {
      }
      
      public function get iGoldUseNum() : int
      {
         return m_iGoldUseNum;
      }
      
      public function get iRound() : int
      {
         return m_iRound;
      }
      
      public function get arrRewarded() : Array
      {
         return m_arrRewarded;
      }
      
      public function updateGoldData(param1:int, param2:int, param3:Array) : void
      {
         m_iGoldUseNum = param1;
         m_iRound = param2;
         m_arrRewarded = param3;
         MallActivityControl.getInstance().springBackRefresh();
         showTip();
      }
      
      private function showTip() : void
      {
         SpecialRewardControl.getInstance().updateCount(17,this.getCanGetRewardNum());
      }
      
      public function getShowTask() : Array
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Boolean = false;
         var _loc6_:Array = [];
         for each(var _loc4_:Object in m_objGoldTask)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc3_ = int(_loc4_.Round);
               if(m_iRound == _loc3_)
               {
                  _loc5_ = int(_loc4_.Index);
                  _loc2_ = true;
                  for each(var _loc1_:int in m_arrRewarded)
                  {
                     if(_loc1_ == _loc5_)
                     {
                        _loc2_ = false;
                        break;
                     }
                  }
                  if(_loc2_)
                  {
                     _loc6_.push(_loc4_);
                  }
               }
            }
         }
         _loc6_.sort(compareByGold);
         return _loc6_;
      }
      
      private function compareByGold(param1:Object, param2:Object) : int
      {
         return int(param1.Count) - int(param2.Count);
      }
      
      private function getCanGetRewardNum() : int
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Boolean = false;
         var _loc8_:Array = [];
         for each(var _loc4_:Object in m_objGoldTask)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc3_ = int(_loc4_.Round);
               if(m_iRound == _loc3_)
               {
                  _loc6_ = int(_loc4_.Index);
                  _loc5_ = int(_loc4_.Count);
                  _loc2_ = true;
                  for each(var _loc1_:int in m_arrRewarded)
                  {
                     if(_loc1_ == _loc6_)
                     {
                        _loc2_ = false;
                        break;
                     }
                  }
                  if(_loc2_ && _loc5_ <= this.m_iGoldUseNum)
                  {
                     _loc8_.push(_loc4_);
                  }
               }
            }
         }
         return int(_loc8_.length);
      }
      
      public function getHasGetRewardNum() : String
      {
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:Boolean = false;
         var _loc12_:int = 0;
         var _loc1_:int = 0;
         var _loc13_:int = 0;
         var _loc11_:PackRewardConfigDataItem = null;
         var _loc4_:Array = [];
         for each(var _loc9_:Object in m_objGoldTask)
         {
            if(_loc9_ && !(_loc9_ is String))
            {
               _loc8_ = int(_loc9_.Round);
               if(m_iRound == _loc8_)
               {
                  _loc10_ = int(_loc9_.Index);
                  _loc3_ = int(_loc9_.Count);
                  _loc6_ = true;
                  for each(var _loc5_:int in m_arrRewarded)
                  {
                     if(_loc5_ == _loc10_)
                     {
                        _loc6_ = false;
                        break;
                     }
                  }
                  if(!_loc6_)
                  {
                     _loc4_.push(_loc9_);
                  }
               }
            }
         }
         for each(var _loc2_:Object in _loc4_)
         {
            _loc13_ = int(_loc2_.RewardId);
            _loc11_ = PackRewardConfigData.getInstance().getItem(_loc13_);
            if(_loc11_ && _loc11_.rawList)
            {
               for each(var _loc7_:PropBaseData in _loc11_.rawList)
               {
                  if(_loc7_.id == 3)
                  {
                     _loc12_ += _loc7_.curHeapNum;
                  }
                  else
                  {
                     _loc1_ += _loc7_.curHeapNum;
                  }
               }
            }
         }
         return _loc12_ + "元宝，" + _loc1_ + "个商城道具";
      }
      
      public function get iHunJieIndex() : int
      {
         return m_iHunJieIndex;
      }
      
      public function set iHunJieIndex(param1:int) : void
      {
         m_iHunJieIndex = param1;
      }
   }
}

