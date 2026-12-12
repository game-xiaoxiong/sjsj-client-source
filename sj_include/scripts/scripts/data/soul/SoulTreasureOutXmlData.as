package data.soul
{
   public class SoulTreasureOutXmlData
   {
      
      private var m_iLevel:int;
      
      private var m_tmOut:int;
      
      public function SoulTreasureOutXmlData()
      {
         super();
      }
      
      public function get level() : int
      {
         return this.m_iLevel;
      }
      
      public function get timeOut() : int
      {
         return this.m_tmOut;
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_iLevel = int(param1["Level"]);
         this.m_tmOut = int(param1["Time"]);
      }
   }
}

