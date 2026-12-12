package func.kingdom.kingdomTower
{
   public class KingdomTowerConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_startTimeStamp:int;
      
      private var m_endTimeStamp:int;
      
      private var m_attackRate:Number;
      
      private var m_desc:String;
      
      private var m_todayEndTime:int;
      
      public function KingdomTowerConfigDataItem(param1:Object)
      {
         super();
         m_id = param1["ID"];
         m_startTimeStamp = param1["StartTime"];
         m_endTimeStamp = param1["EndTime"];
         m_attackRate = param1["AttackRate"];
         m_desc = param1["Descript"];
         m_todayEndTime = int(param1["TodayEndTime"]);
      }
      
      public function get todayEndTime() : int
      {
         return m_todayEndTime;
      }
      
      public function get desc() : String
      {
         return m_desc;
      }
      
      public function get attackRate() : Number
      {
         return m_attackRate;
      }
      
      public function get endTimeStamp() : int
      {
         return m_endTimeStamp;
      }
      
      public function get startTimeStamp() : int
      {
         return m_startTimeStamp;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

