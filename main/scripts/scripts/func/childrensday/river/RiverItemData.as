package func.childrensday.river
{
   import func.childrensday.ChildrensDayData;
   
   public class RiverItemData
   {
      
      private var m_index:int;
      
      private var m_rewardInfo:OneRewardInfo;
      
      private var m_zongziId:int;
      
      private var m_throwTime:int;
      
      public function RiverItemData(param1:int, param2:int, param3:int, param4:int)
      {
         super();
         this.m_index = param1;
         this.m_rewardInfo = ChildrensDayData.getRewardInfoById(param2);
         this.m_zongziId = param3;
         this.m_throwTime = param4;
      }
      
      public function get index() : int
      {
         return this.m_index;
      }
      
      public function get time() : int
      {
         return this.m_throwTime;
      }
      
      public function get rewardInfo() : OneRewardInfo
      {
         return m_rewardInfo;
      }
      
      public function get zongziId() : int
      {
         return this.m_zongziId;
      }
   }
}

