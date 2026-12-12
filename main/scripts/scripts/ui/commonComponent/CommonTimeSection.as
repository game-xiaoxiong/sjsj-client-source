package ui.commonComponent
{
   import utils.DateManage;
   
   public class CommonTimeSection
   {
      
      private var m_timeStr:String;
      
      private var m_timeArr:Array = [0,0,0,0];
      
      public function CommonTimeSection()
      {
         super();
      }
      
      public function set timeArr(param1:Array) : void
      {
         m_timeArr = param1;
      }
      
      public function get timeArr() : Array
      {
         return m_timeArr;
      }
      
      public function get timeStr() : String
      {
         return m_timeStr;
      }
      
      public function set timeStr(param1:String) : void
      {
         m_timeStr = param1;
      }
      
      public function get endTimeStamp() : Number
      {
         return DateManage.getInstance().getTodayTimeStamp(m_timeArr[2],m_timeArr[3],0);
      }
      
      public function get startTimeStamp() : Number
      {
         return DateManage.getInstance().getTodayTimeStamp(m_timeArr[0],m_timeArr[1],0);
      }
      
      public function calTimeOffset() : Number
      {
         var _loc1_:Number = Number(DateManage.getInstance().getTime().time);
         if(_loc1_ >= startTimeStamp && _loc1_ <= endTimeStamp)
         {
            return 0;
         }
         if(_loc1_ < startTimeStamp)
         {
            return _loc1_ - startTimeStamp;
         }
         _loc1_ > endTimeStamp;
         return _loc1_ - endTimeStamp;
      }
   }
}

