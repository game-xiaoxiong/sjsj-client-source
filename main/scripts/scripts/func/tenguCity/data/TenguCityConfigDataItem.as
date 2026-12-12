package func.tenguCity.data
{
   import utils.StringUtil;
   
   public class TenguCityConfigDataItem
   {
      
      private var m_progressId:int;
      
      private var m_passId:int;
      
      private var m_storyId:int;
      
      private var m_progressValue:int;
      
      private var m_buildingId:int;
      
      private var m_startProgress:int;
      
      private var m_endProgress:int;
      
      private var m_sunquanDesc:String;
      
      public function TenguCityConfigDataItem(param1:Object)
      {
         super();
         m_progressId = int(param1["ProgressId"]);
         m_passId = int(param1["PassId"]);
         m_storyId = int(param1["StoryId"]);
         var _loc2_:Array = StringUtil.extractStringToIntArray(param1["ProgressValue"].toString());
         m_startProgress = _loc2_[0];
         m_endProgress = _loc2_[1];
         m_buildingId = int(param1["BuildingId"]);
         m_sunquanDesc = param1["SunquanDesc"];
      }
      
      public function get endProgress() : int
      {
         return m_endProgress;
      }
      
      public function get startProgress() : int
      {
         return m_startProgress;
      }
      
      public function get buildingId() : int
      {
         return m_buildingId;
      }
      
      public function get progressValue() : int
      {
         return m_progressValue;
      }
      
      public function get storyId() : int
      {
         return m_storyId;
      }
      
      public function get passId() : int
      {
         return m_passId;
      }
      
      public function get progressId() : int
      {
         return m_progressId;
      }
      
      public function get sunquanDesc() : String
      {
         return m_sunquanDesc;
      }
   }
}

