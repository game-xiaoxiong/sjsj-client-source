package data.passData
{
   public class LimitGroupData
   {
      
      private var m_id:int;
      
      private var m_passIdArr:Array;
      
      private var m_maxCnt:int;
      
      private var m_gpExtra:int;
      
      private var m_holidayExtra:int;
      
      public function LimitGroupData()
      {
         super();
      }
      
      public function get gpExtra() : int
      {
         return this.m_gpExtra;
      }
      
      public function set gpExtra(param1:int) : void
      {
         this.m_gpExtra = param1;
      }
      
      public function get holidayExtra() : int
      {
         return this.m_holidayExtra;
      }
      
      public function set holidayExtra(param1:int) : void
      {
         this.m_holidayExtra = param1;
      }
      
      public function get maxCnt() : int
      {
         return this.m_maxCnt;
      }
      
      public function set maxCnt(param1:int) : void
      {
         this.m_maxCnt = param1;
      }
      
      public function get passIdArr() : Array
      {
         return this.m_passIdArr;
      }
      
      public function set passIdArr(param1:Array) : void
      {
         this.m_passIdArr = param1;
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function set id(param1:int) : void
      {
         this.m_id = param1;
      }
   }
}

