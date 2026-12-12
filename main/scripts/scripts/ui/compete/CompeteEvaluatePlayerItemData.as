package ui.compete
{
   import control.room.PK2Control;
   import control.room.PK2KillCount;
   import data.PlayerData;
   
   public class CompeteEvaluatePlayerItemData
   {
      
      private var m_result:int;
      
      private var m_playerData:PlayerData;
      
      private var m_extraExp:int;
      
      private var m_totalExp:int;
      
      private var m_doubleHitNum:int;
      
      private var m_hurtNum:int;
      
      private var m_winCount:int;
      
      private var m_killCount:int;
      
      public var duelValue:int;
      
      public var PKKingChange:int;
      
      public var todayScore:int;
      
      public var totalScore:int;
      
      public var iconArr:Array;
      
      private var m_dieNum:int;
      
      private var m_totalDamage:int;
      
      private var m_boxId:int;
      
      public function CompeteEvaluatePlayerItemData(param1:int, param2:PlayerData, param3:int, param4:int, param5:int, param6:int, param7:int, param8:int, param9:int)
      {
         super();
         this.m_result = param1;
         this.m_playerData = param2;
         this.m_totalExp = param3;
         this.m_extraExp = param4;
         this.m_doubleHitNum = param5;
         this.m_hurtNum = param6;
         this.m_winCount = param7;
         this.duelValue = param8;
         this.PKKingChange = param9;
      }
      
      public function get totalDamage() : int
      {
         var _loc1_:PK2KillCount = PK2Control.getInstance().getKillCountByObjId(playerData.objId);
         if(_loc1_)
         {
            return _loc1_.totalDamage;
         }
         return 0;
      }
      
      public function get dieNum() : int
      {
         var _loc1_:PK2KillCount = PK2Control.getInstance().getKillCountByObjId(playerData.objId);
         if(_loc1_)
         {
            return _loc1_.deadCount;
         }
         return 0;
      }
      
      public function get killCount() : int
      {
         var _loc1_:PK2KillCount = PK2Control.getInstance().getKillCountByObjId(playerData.objId);
         if(_loc1_)
         {
            return _loc1_.killCount;
         }
         return 0;
      }
      
      public function get playerData() : PlayerData
      {
         return this.m_playerData;
      }
      
      public function get doubleHitNum() : int
      {
         return this.m_doubleHitNum;
      }
      
      public function get extraExp() : int
      {
         return this.m_extraExp;
      }
      
      public function get totalExp() : int
      {
         return this.m_totalExp;
      }
      
      public function get boxId() : int
      {
         return this.m_boxId;
      }
      
      public function get hurtNum() : int
      {
         return this.m_hurtNum;
      }
      
      public function get winCount() : int
      {
         return this.m_winCount;
      }
      
      public function get result() : int
      {
         return this.m_result;
      }
   }
}

