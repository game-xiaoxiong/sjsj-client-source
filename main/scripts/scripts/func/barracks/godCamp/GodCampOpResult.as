package func.barracks.godCamp
{
   public class GodCampOpResult
   {
      
      private var m_pidFrom:int;
      
      private var m_accountFrom:String;
      
      private var m_nameFrom:String;
      
      private var m_opType:int;
      
      private var m_result:int;
      
      private var m_barrackId:int;
      
      private var m_barrackName:String;
      
      public function GodCampOpResult()
      {
         super();
      }
      
      public function get barrackName() : String
      {
         return m_barrackName;
      }
      
      public function set barrackName(param1:String) : void
      {
         m_barrackName = param1;
      }
      
      public function get result() : int
      {
         return m_result;
      }
      
      public function set result(param1:int) : void
      {
         m_result = param1;
      }
      
      public function get opType() : int
      {
         return m_opType;
      }
      
      public function set opType(param1:int) : void
      {
         m_opType = param1;
      }
      
      public function get nameFrom() : String
      {
         return m_nameFrom;
      }
      
      public function set nameFrom(param1:String) : void
      {
         m_nameFrom = param1;
      }
      
      public function get accountFrom() : String
      {
         return m_accountFrom;
      }
      
      public function set accountFrom(param1:String) : void
      {
         m_accountFrom = param1;
      }
      
      public function get barrackId() : int
      {
         return m_barrackId;
      }
      
      public function set barrackId(param1:int) : void
      {
         m_barrackId = param1;
      }
      
      public function get pidFrom() : int
      {
         return m_pidFrom;
      }
      
      public function set pidFrom(param1:int) : void
      {
         m_pidFrom = param1;
      }
   }
}

