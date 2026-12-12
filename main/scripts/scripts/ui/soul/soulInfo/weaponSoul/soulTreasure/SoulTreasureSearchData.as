package ui.soul.soulInfo.weaponSoul.soulTreasure
{
   public class SoulTreasureSearchData
   {
      
      private var m_iLevel:int;
      
      private var m_strItemID:String;
      
      private var m_tmLastTime:int;
      
      public function SoulTreasureSearchData()
      {
         super();
      }
      
      public function get level() : int
      {
         return m_iLevel;
      }
      
      public function set level(param1:int) : void
      {
         m_iLevel = param1;
      }
      
      public function get itemID() : String
      {
         return m_strItemID;
      }
      
      public function set itemID(param1:String) : void
      {
         m_strItemID = param1;
      }
      
      public function get lastTime() : int
      {
         return m_tmLastTime;
      }
      
      public function set lastTime(param1:int) : void
      {
         m_tmLastTime = param1;
      }
   }
}

