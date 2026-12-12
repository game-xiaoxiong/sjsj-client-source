package func.sportGameThird.data
{
   import utils.DateManage;
   import utils.StringUtil;
   
   public class SportGameProgressConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_progressName:String;
      
      private var m_progressDate:Array;
      
      private var m_progressContent:Array;
      
      public function SportGameProgressConfigDataItem(param1:Object)
      {
         super();
         m_id = param1["Id"];
         m_progressName = param1["ProgressName"];
         m_progressDate = StringUtil.extractStringToArray(param1["ProgressDate"]);
         m_progressContent = StringUtil.extractStringToArray(param1["ProgressContent"]);
      }
      
      public function get progressDate() : Array
      {
         return m_progressDate;
      }
      
      public function get progressContent() : Array
      {
         return m_progressContent;
      }
      
      public function checkTodayProgress() : Boolean
      {
         var _loc1_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc1_ >= m_progressDate[0] && _loc1_ <= m_progressDate[1])
         {
            return true;
         }
         return false;
      }
      
      public function get progressName() : String
      {
         return m_progressName;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

