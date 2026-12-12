package data.soul
{
   import utils.StringUtil;
   
   public class SoulTreasureBaseXmlData
   {
      
      private var m_idTreasure:int;
      
      private var m_iPosition:int;
      
      private var m_iQuality:int;
      
      private var m_arrParam:Array;
      
      public function SoulTreasureBaseXmlData()
      {
         super();
      }
      
      public function get ItemID() : int
      {
         return this.m_idTreasure;
      }
      
      public function get Position() : int
      {
         return this.m_iPosition;
      }
      
      public function get Quality() : int
      {
         return this.m_iQuality;
      }
      
      public function get Param() : Array
      {
         return this.m_arrParam;
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_idTreasure = int(param1["ItemID"]);
         this.m_iPosition = int(param1["Position"]);
         this.m_iQuality = int(param1["Quality"]);
         this.m_arrParam = StringUtil.extractStringToArray(param1["DestParam"],";");
      }
   }
}

