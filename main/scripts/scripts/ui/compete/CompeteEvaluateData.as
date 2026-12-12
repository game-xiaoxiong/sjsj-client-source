package ui.compete
{
   import control.room.PK2Control;
   import control.room.PK2KillCount;
   import data.GameData;
   
   public class CompeteEvaluateData
   {
      
      public static const BATTLE_TIME:int = 0;
      
      public static const MAX_HIT:int = 1;
      
      public static const HURT_COUNT:int = 2;
      
      public static const WIN_COUNT:int = 3;
      
      private var m_winPlayerArr:Array;
      
      private var m_losePlayerArr:Array;
      
      private var m_playerArr:Array;
      
      public function CompeteEvaluateData()
      {
         super();
         this.clear();
      }
      
      public function checkIsWin() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:CompeteEvaluatePlayerItemData = null;
         if(m_winPlayerArr == null)
         {
            return false;
         }
         _loc1_ = 0;
         while(_loc1_ < m_winPlayerArr.length)
         {
            _loc2_ = m_winPlayerArr[_loc1_] as CompeteEvaluatePlayerItemData;
            if(_loc2_ && _loc2_.playerData.id == GameData.g_id)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function get winPlayerArr() : Array
      {
         return m_winPlayerArr;
      }
      
      public function get losePlayerArr() : Array
      {
         return m_losePlayerArr;
      }
      
      public function get playerArr() : Array
      {
         return m_playerArr;
      }
      
      public function set playerArr(param1:Array) : void
      {
         m_playerArr = param1;
      }
      
      public function get complete() : Boolean
      {
         if(this.m_winPlayerArr.length >= 1 && this.m_losePlayerArr.length >= 1)
         {
            return true;
         }
         return false;
      }
      
      public function clear() : void
      {
         this.m_winPlayerArr = [];
         this.m_losePlayerArr = [];
         this.m_playerArr = [];
      }
      
      public function getWinnerById(param1:int) : CompeteEvaluatePlayerItemData
      {
         return this.m_winPlayerArr[param1];
      }
      
      public function getLoserById(param1:int) : CompeteEvaluatePlayerItemData
      {
         return this.m_losePlayerArr[param1];
      }
      
      public function get winner() : CompeteEvaluatePlayerItemData
      {
         return this.m_winPlayerArr[0];
      }
      
      public function get loser() : CompeteEvaluatePlayerItemData
      {
         return this.m_losePlayerArr[0];
      }
      
      public function getMaxDamage() : int
      {
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:PK2KillCount = null;
         var _loc6_:int = 0;
         var _loc5_:Array = m_playerArr;
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc3_ = int((_loc5_[_loc4_] as CompeteEvaluatePlayerItemData).playerData.objId);
            _loc2_ = PK2Control.getInstance().getKillCountByObjId(_loc3_);
            if(_loc2_)
            {
               _loc6_ = _loc2_.totalDamage;
               if(_loc6_ > _loc1_)
               {
                  _loc1_ = _loc6_;
               }
            }
            _loc4_++;
         }
         return _loc1_ == 0 ? 2147483647 : _loc1_;
      }
      
      public function getSportsData(param1:int, param2:int, param3:int) : void
      {
      }
      
      private function pushInArrayBySort(param1:Array, param2:CompeteEvaluatePlayerItemData) : void
      {
         var _loc3_:PK2KillCount = PK2Control.getInstance().getKillCountByObjId(param2.playerData.objId);
      }
      
      public function sortPlayerArr() : void
      {
         m_winPlayerArr.sortOn("totalDamage",0x10 | 2);
         m_losePlayerArr.sortOn("totalDamage",0x10 | 2);
      }
      
      public function pushPlayerData(param1:CompeteEvaluatePlayerItemData) : void
      {
         if(param1.result == 0)
         {
            this.m_winPlayerArr.push(param1);
         }
         else
         {
            this.m_losePlayerArr.push(param1);
         }
         this.m_playerArr.push(param1);
      }
      
      public function getPlayerByIndex(param1:int) : CompeteEvaluatePlayerItemData
      {
         var _loc2_:CompeteEvaluatePlayerItemData = null;
         for each(_loc2_ in this.m_winPlayerArr)
         {
            if(_loc2_ && _loc2_.playerData.id == param1)
            {
               return _loc2_;
            }
         }
         for each(_loc2_ in this.m_winPlayerArr)
         {
            if(_loc2_ && _loc2_.playerData.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}

