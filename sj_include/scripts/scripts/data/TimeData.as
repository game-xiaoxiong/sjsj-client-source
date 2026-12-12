package data
{
   public class TimeData
   {
      
      private var m_year:int;
      
      private var m_month:int;
      
      private var m_day:int;
      
      private var m_hour:int;
      
      private var m_minute:int;
      
      private var m_second:int;
      
      public function TimeData()
      {
         super();
      }
      
      public function get year() : int
      {
         return this.m_year;
      }
      
      public function set year(param1:int) : void
      {
         this.m_year = param1;
      }
      
      public function get month() : int
      {
         return this.m_month;
      }
      
      public function set month(param1:int) : void
      {
         this.m_month = param1;
      }
      
      public function get day() : int
      {
         return this.m_day;
      }
      
      public function set day(param1:int) : void
      {
         this.m_day = param1;
      }
      
      public function get hour() : int
      {
         return this.m_hour;
      }
      
      public function set hour(param1:int) : void
      {
         this.m_hour = param1;
      }
      
      public function get minute() : int
      {
         return this.m_minute;
      }
      
      public function set minute(param1:int) : void
      {
         this.m_minute = param1;
      }
      
      public function get second() : int
      {
         return this.m_second;
      }
      
      public function set second(param1:int) : void
      {
         this.m_second = param1;
      }
   }
}

