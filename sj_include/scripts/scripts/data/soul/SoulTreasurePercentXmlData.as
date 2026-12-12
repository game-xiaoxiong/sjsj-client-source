package data.soul
{
   import flash.utils.Dictionary;
   
   public class SoulTreasurePercentXmlData
   {
      
      private var m_iLevel:int;
      
      private var m_dicWeaponSoul:Dictionary;
      
      public function SoulTreasurePercentXmlData()
      {
         super();
         this.m_dicWeaponSoul = new Dictionary();
      }
      
      public function get Level() : int
      {
         return this.m_iLevel;
      }
      
      public function getPercent(param1:int) : int
      {
         return this.m_dicWeaponSoul[param1];
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_iLevel = int(param1["Level"]);
         var _loc2_:int = 0;
         while(_loc2_ <= 10)
         {
            this.m_dicWeaponSoul[_loc2_] = int(param1["SoulLevel" + _loc2_]);
            _loc2_++;
         }
      }
   }
}

