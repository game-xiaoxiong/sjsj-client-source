package data.propData
{
   public class SuitData extends PropBaseData
   {
      
      private var m_suitId:int;
      
      private var m_equipMaxNum:int;
      
      private var m_equipIdStr:String;
      
      private var m_suitCount:String;
      
      private var m_suitProID:String;
      
      private var m_suitProValue:String;
      
      public function SuitData()
      {
         super();
      }
      
      public function get suitProValue() : String
      {
         return this.m_suitProValue;
      }
      
      public function set suitProValue(param1:String) : void
      {
         this.m_suitProValue = param1;
      }
      
      public function get suitProID() : String
      {
         return this.m_suitProID;
      }
      
      public function set suitProID(param1:String) : void
      {
         this.m_suitProID = param1;
      }
      
      public function get suitCount() : String
      {
         return this.m_suitCount;
      }
      
      public function set suitCount(param1:String) : void
      {
         this.m_suitCount = param1;
      }
      
      public function get suitId() : int
      {
         return this.m_suitId;
      }
      
      public function set suitId(param1:int) : void
      {
         this.m_suitId = param1;
      }
      
      public function get equipMaxNum() : int
      {
         return this.m_equipMaxNum;
      }
      
      public function set equipMaxNum(param1:int) : void
      {
         this.m_equipMaxNum = param1;
      }
      
      public function get equipIdStr() : String
      {
         return this.m_equipIdStr;
      }
      
      public function set equipIdStr(param1:String) : void
      {
         this.m_equipIdStr = param1;
      }
   }
}

