package func.explore.data
{
   import data.propData.PropBaseData;
   
   public class ExploreTaskConfigDataItem
   {
      
      public var m_taskId:int;
      
      public var m_taskInfo:String;
      
      public var m_rewardVec:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      public function ExploreTaskConfigDataItem()
      {
         super();
      }
   }
}

