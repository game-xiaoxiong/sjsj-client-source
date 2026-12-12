package data.topsspeed
{
   import flash.utils.Dictionary;
   
   public class TopsSpeedData
   {
      
      private static var m_instance:TopsSpeedData;
      
      private var m_dicTimes:Dictionary = new Dictionary();
      
      public function TopsSpeedData()
      {
         super();
      }
      
      public static function get instance() : TopsSpeedData
      {
         if(m_instance == null)
         {
            m_instance = new TopsSpeedData();
         }
         return m_instance;
      }
      
      public function setTimeByPassId(param1:int, param2:int) : void
      {
         this.m_dicTimes[param1] = param2;
      }
      
      public function getTimeByPassId(param1:int) : int
      {
         if(this.m_dicTimes.hasOwnProperty(param1))
         {
            return this.m_dicTimes[param1];
         }
         return 0;
      }
   }
}

