package ui.newReward
{
   public class RewardData
   {
      
      public var itemNum:int;
      
      public var itemVec:Vector.<RewardItemData>;
      
      public function RewardData()
      {
         super();
         this.reset();
      }
      
      public function reset() : void
      {
         itemNum = 4;
         itemVec = new Vector.<RewardItemData>();
      }
      
      public function clearItemData() : void
      {
         itemVec = new Vector.<RewardItemData>();
      }
   }
}

