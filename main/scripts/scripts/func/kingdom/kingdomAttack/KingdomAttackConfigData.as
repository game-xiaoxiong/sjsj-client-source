package func.kingdom.kingdomAttack
{
   public class KingdomAttackConfigData
   {
      
      private static var g_instance:KingdomAttackConfigData;
      
      private var m_byMyWallLevelResArr:Array = [];
      
      private var m_byEnemyWallLevelResArr:Array = [];
      
      private var m_byEnemySoulLevelResArr:Array = [];
      
      private var m_enemyRes:Array = [];
      
      public function KingdomAttackConfigData()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initConfig();
      }
      
      public static function getInstance() : KingdomAttackConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new KingdomAttackConfigData();
         return g_instance;
      }
      
      private function countByLevel(param1:Number, param2:Number, param3:int) : Number
      {
         if(param3 == 1)
         {
            return param1;
         }
         return countByLevel(param1,param2,param3 - 1) + param3 * param2;
      }
      
      private function initConfig() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 25)
         {
            m_byMyWallLevelResArr[_loc1_] = [];
            m_byMyWallLevelResArr[_loc1_][33] = countByLevel(1,0.6,_loc1_);
            m_byMyWallLevelResArr[_loc1_][34] = countByLevel(2,1.7,_loc1_);
            m_byEnemyWallLevelResArr[_loc1_] = [];
            m_byEnemyWallLevelResArr[_loc1_][33] = countByLevel(1,0.5,_loc1_);
            m_byEnemyWallLevelResArr[_loc1_][34] = countByLevel(2,1,_loc1_);
            m_enemyRes[_loc1_] = [];
            m_enemyRes[_loc1_][1] = 1000 * _loc1_;
            _loc1_++;
         }
         _loc2_ = 1;
         while(_loc2_ <= 100)
         {
            m_byEnemySoulLevelResArr[_loc2_] = [];
            m_byEnemySoulLevelResArr[_loc2_][33] = 1 + 0.5 * (_loc2_ - 1);
            m_byEnemySoulLevelResArr[_loc2_][34] = 2 + 1.5 * (_loc2_ - 1);
            _loc2_++;
         }
      }
      
      public function getWinRes_attack(param1:int, param2:int, param3:int, param4:int, param5:Number = 1) : int
      {
         var _loc6_:Number = Number(m_byMyWallLevelResArr[param2][param1]);
         var _loc7_:Number = Number(m_byEnemyWallLevelResArr[param3][param1]);
         var _loc8_:Number = Number(m_byEnemySoulLevelResArr[param4][param1]);
         return (_loc6_ + _loc7_ + _loc8_) * param5;
      }
      
      public function getWinRes_defense(param1:int, param2:int) : int
      {
         return m_enemyRes[param2][param1];
      }
      
      public function getLoseDuration_defense() : int
      {
         return 5;
      }
   }
}

