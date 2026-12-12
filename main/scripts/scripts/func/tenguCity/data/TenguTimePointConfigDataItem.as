package func.tenguCity.data
{
   import utils.DateManage;
   
   public class TenguTimePointConfigDataItem
   {
      
      private var m_startTime:Date;
      
      private var m_endTime:Date;
      
      private var m_startTimeStr:String;
      
      private var m_endTimeStr:String;
      
      private var m_startValue:int;
      
      private var m_endValue:int;
      
      private var m_timePointId:int;
      
      public function TenguTimePointConfigDataItem()
      {
         super();
      }
      
      public function get endTimeStr() : String
      {
         return m_endTimeStr;
      }
      
      public function set endTimeStr(param1:String) : void
      {
         m_endTimeStr = param1;
      }
      
      public function get startTimeStr() : String
      {
         return m_startTimeStr;
      }
      
      public function set startTimeStr(param1:String) : void
      {
         m_startTimeStr = param1;
      }
      
      public function get timePointId() : int
      {
         return m_timePointId;
      }
      
      public function set timePointId(param1:int) : void
      {
         m_timePointId = param1;
      }
      
      public function get endValue() : int
      {
         return m_endValue;
      }
      
      public function set endValue(param1:int) : void
      {
         m_endValue = param1;
      }
      
      public function get startValue() : int
      {
         return m_startValue;
      }
      
      public function set startValue(param1:int) : void
      {
         m_startValue = param1;
      }
      
      public function get endTime() : Date
      {
         return m_endTime;
      }
      
      public function setEndPoint(param1:String) : void
      {
         m_endTimeStr = param1;
         m_endTime = DateManage.getInstance().getDateByStr(param1);
      }
      
      public function get startTime() : Date
      {
         return m_startTime;
      }
      
      public function setStartPoint(param1:String) : void
      {
         m_startTimeStr = param1;
         m_startTime = DateManage.getInstance().getDateByStr(param1);
      }
   }
}

