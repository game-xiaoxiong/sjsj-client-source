package func.soulWalked
{
   import utils.StringUtil;
   
   public class WalkedData
   {
      
      private var m_soulId:int;
      
      private var m_soulNation:int;
      
      private var m_active:Boolean;
      
      private var m_mainType:int;
      
      private var m_openDay:int;
      
      private var m_itemNum:int;
      
      private var m_rewardStatusList:Array = [];
      
      public function WalkedData(param1:int)
      {
         super();
         this.m_mainType = param1;
      }
      
      public function set isActive(param1:Boolean) : void
      {
         m_active = param1;
      }
      
      public function get isActive() : Boolean
      {
         return m_active;
      }
      
      public function get soulNation() : int
      {
         return m_soulNation;
      }
      
      public function get soulId() : int
      {
         return m_soulId;
      }
      
      public function get itemNum() : int
      {
         return m_itemNum;
      }
      
      public function get openDay() : int
      {
         return m_openDay;
      }
      
      public function updateWalkedData(param1:int, param2:int, param3:int, param4:int, param5:Array) : void
      {
         m_openDay = param1;
         m_itemNum = param2;
         m_soulId = param3;
         m_soulNation = param4;
         m_rewardStatusList = param5;
      }
      
      public function checkRewardStatus(param1:Object) : int
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc2_:int = 0;
         var _loc7_:int = 1;
         var _loc6_:int = int(param1["SubType"]);
         if(this.openDay >= _loc6_ || _loc6_ == 7)
         {
            _loc3_ = StringUtil.extractStringToArray(param1["Cost"],";");
            _loc4_ = StringUtil.extractStringToIntArray(_loc3_[0]);
            _loc5_ = [];
            if(_loc3_.length > 1)
            {
               _loc5_ = StringUtil.extractStringToIntArray(_loc3_[1]);
            }
            _loc2_ = int(param1["ExchangeId"]);
            if(m_rewardStatusList[_loc2_] && m_rewardStatusList[_loc2_] == 1)
            {
               _loc7_ = 0;
            }
            else if(this.itemNum >= _loc4_[1])
            {
               if(_loc5_.length == 0)
               {
                  _loc7_ = 2;
               }
            }
         }
         return _loc7_;
      }
      
      public function checkRewadNotAllGet() : Boolean
      {
         for each(var _loc1_:int in m_rewardStatusList)
         {
            if(_loc1_ != 1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getRewardRedCount() : int
      {
         var _loc5_:int = 0;
         var _loc2_:String = null;
         var _loc4_:Array = null;
         var _loc6_:Boolean = false;
         var _loc3_:int = 0;
         var _loc1_:Array = SoulWalkedControl.getInstance().walkedExchangeList[this.m_mainType];
         if(_loc1_ && _loc1_.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc1_.length)
            {
               _loc2_ = _loc1_[_loc5_]["Condition"];
               _loc4_ = _loc2_.split(",");
               _loc6_ = true;
               if(_loc4_ && _loc4_.length > 0)
               {
                  if(_loc4_[0] == 1)
                  {
                     if(_loc4_[1] != this.soulNation)
                     {
                        _loc6_ = false;
                     }
                  }
                  else if(_loc4_[0] == 2)
                  {
                     if(_loc4_[1] != this.soulId)
                     {
                        _loc6_ = false;
                     }
                  }
               }
               if(_loc6_ && this.checkRewardStatus(_loc1_[_loc5_]) == 2)
               {
                  _loc3_ += 1;
               }
               _loc5_++;
            }
         }
         return _loc3_;
      }
   }
}

