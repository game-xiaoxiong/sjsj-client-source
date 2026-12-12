package func.sportGameThird.data
{
   import utils.StringUtil;
   
   public class SportGameSoulStarConfigDataItem
   {
      
      private var m_idDate:int;
      
      private var m_arrSoulID:Array;
      
      public function SportGameSoulStarConfigDataItem(param1:Object)
      {
         super();
         m_idDate = param1["Date"];
         m_arrSoulID = StringUtil.extractStringToArray(param1["SoulID"],",");
      }
      
      public function get Date() : int
      {
         return m_idDate;
      }
      
      public function get SoulID() : Array
      {
         return m_arrSoulID;
      }
   }
}

