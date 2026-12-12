package utils
{
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulTreasureBaseXmlData;
   
   public class MissionCalculateControl
   {
      
      private static var g_instance:MissionCalculateControl;
      
      private var m_maxWeaponSoulLevel:Array = [0,0,0,0,0];
      
      private var m_numOfSoulWith6Inscription:int = 0;
      
      private var m_numOfSoulWith6Treasure:int = 0;
      
      private var m_maxHighQualityNum:int = 0;
      
      private var m_numOfSoulWith100Level:int = 0;
      
      private var m_numOfSoulWithRareAbility:int = 0;
      
      private var m_numOfSoulWithInscription:int = 0;
      
      private var m_maxTopQualityNum:int = 0;
      
      public function MissionCalculateControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : MissionCalculateControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new MissionCalculateControl();
         return g_instance;
      }
      
      public function get maxTopQualityNum() : int
      {
         return m_maxTopQualityNum;
      }
      
      public function get numOfSoulWithInscription() : int
      {
         return m_numOfSoulWithInscription;
      }
      
      public function get numOfSoulWithRareAbility() : int
      {
         return m_numOfSoulWithRareAbility;
      }
      
      public function get numOfSoulWith100Level() : int
      {
         return m_numOfSoulWith100Level;
      }
      
      public function get maxHighQualityNum() : int
      {
         return m_maxHighQualityNum;
      }
      
      public function get numOfSoulWith6Treasure() : int
      {
         return m_numOfSoulWith6Treasure;
      }
      
      public function get numOfSoulWith6Inscription() : int
      {
         return m_numOfSoulWith6Inscription;
      }
      
      public function get maxWeaponSoulLevel() : Array
      {
         return m_maxWeaponSoulLevel;
      }
      
      public function foreachSoul() : void
      {
         var _loc2_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc3_:Vector.<PropBaseData> = undefined;
         var _loc7_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc6_:SoulTreasureBaseXmlData = null;
         var _loc5_:int = 0;
         m_maxWeaponSoulLevel = [0,0,0,0,0];
         m_numOfSoulWith6Inscription = 0;
         m_numOfSoulWith6Treasure = 0;
         m_maxHighQualityNum = 0;
         m_numOfSoulWith100Level = 0;
         m_numOfSoulWithRareAbility = 0;
         m_numOfSoulWithInscription = 0;
         m_maxTopQualityNum = 0;
         var _loc9_:Array = GameData.g_goodsList.getAllSoulItems();
         _loc2_ = 0;
         while(_loc2_ < _loc9_.length)
         {
            _loc8_ = _loc9_[_loc2_];
            if(_loc8_.weaponSoulLevel > m_maxWeaponSoulLevel[_loc8_.weaponSoulType - 1])
            {
               m_maxWeaponSoulLevel[_loc8_.weaponSoulType - 1] = _loc8_.weaponSoulLevel;
            }
            if(_loc8_.getInscriptionFitHole() == 6)
            {
               m_numOfSoulWith6Inscription = m_numOfSoulWith6Inscription + 1;
            }
            if(_loc8_.getInscriptionHole(1) != 0)
            {
               m_numOfSoulWithInscription = m_numOfSoulWithInscription + 1;
            }
            _loc3_ = _loc8_.getSoulTreasureVec();
            if(_loc3_.length >= 6)
            {
               m_numOfSoulWith6Treasure = m_numOfSoulWith6Treasure + 1;
            }
            _loc7_ = 0;
            _loc1_ = 0;
            _loc4_ = null;
            _loc6_ = null;
            _loc5_ = 0;
            if(_loc3_.length >= 6)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _loc4_ = _loc3_[_loc5_];
                  _loc6_ = SoulModel.getInstance().getSoulTreasureBase().getValue(_loc4_.itemId) as SoulTreasureBaseXmlData;
                  if(_loc6_.Quality == 5 && _loc3_.length >= 6)
                  {
                     _loc7_++;
                  }
                  if(_loc6_.Quality == 6 && _loc3_.length >= 6)
                  {
                     _loc1_++;
                  }
                  _loc5_++;
               }
            }
            if(_loc7_ > m_maxHighQualityNum)
            {
               m_maxHighQualityNum = _loc7_;
            }
            if(_loc1_ > m_maxTopQualityNum)
            {
               m_maxTopQualityNum = _loc1_;
            }
            if(_loc8_.soulBallLv >= 100)
            {
               m_numOfSoulWith100Level = m_numOfSoulWith100Level + 1;
            }
            if(_loc8_.extendAbility >= 8)
            {
               m_numOfSoulWithRareAbility = m_numOfSoulWithRareAbility + 1;
            }
            _loc2_++;
         }
      }
   }
}

