package data.soul
{
   public class SoulTreasureShowXmlData
   {
      
      private var m_idNum:int;
      
      private var m_strName:String;
      
      private var m_idRes:String;
      
      private var m_strDescribe:String;
      
      public function SoulTreasureShowXmlData()
      {
         super();
      }
      
      public function get numId() : int
      {
         return this.m_idNum;
      }
      
      public function get Name() : String
      {
         return this.m_strName;
      }
      
      public function get ResId() : String
      {
         return this.m_idRes;
      }
      
      public function get Describe() : String
      {
         return this.m_strDescribe;
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_idNum = int(param1["numId"]);
         this.m_strName = String(param1["Name"]);
         this.m_idRes = String(param1["ResId"]);
         this.m_strDescribe = String(param1["Describe"]);
      }
   }
}

