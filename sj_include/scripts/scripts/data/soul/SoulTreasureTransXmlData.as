package data.soul
{
   import flash.utils.Dictionary;
   
   public class SoulTreasureTransXmlData
   {
      
      private var m_iLevel:int = 0;
      
      private var m_dicLevelUp:Dictionary;
      
      public function SoulTreasureTransXmlData()
      {
         super();
         this.m_dicLevelUp = new Dictionary();
      }
      
      public function get Level() : int
      {
         return this.m_iLevel;
      }
      
      public function getLevelUp(param1:int) : int
      {
         return this.m_dicLevelUp[param1];
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_iLevel = int(param1["Level"]);
         var _loc2_:int = 1;
         while(_loc2_ <= 6)
         {
            this.m_dicLevelUp[_loc2_] = int(param1["LevelUp" + _loc2_]);
            _loc2_++;
         }
      }
   }
}

