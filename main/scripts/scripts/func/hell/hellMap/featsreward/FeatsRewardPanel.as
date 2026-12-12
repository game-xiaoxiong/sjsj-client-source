package func.hell.hellMap.featsreward
{
   import flash.display.MovieClip;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapLevelConfigData;
   import func.hell.hellMap.data.HellMapLevelConfigDataItem;
   import ui.commonComponent.CommonWindow;
   
   public class FeatsRewardPanel extends CommonWindow
   {
      
      private var m_vecRewardItems:Vector.<FeatsRewardItem>;
      
      public function FeatsRewardPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_vecRewardItems = new Vector.<FeatsRewardItem>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_vecRewardItems.push(new FeatsRewardItem(m_mainView["fla_mcReward" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FeatsRewardUI";
         mainViewClass = "Fla_FeatsReward_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         updateData();
      }
      
      private function updateData() : void
      {
         var _loc3_:HellMapLevelConfigDataItem = HellMapLevelConfigData.getInstance().getItemByReputation(HellMapControl.getInstance().funcData.reputation);
         var _loc1_:int = _loc3_.id;
         for each(var _loc2_:FeatsRewardItem in m_vecRewardItems)
         {
            _loc2_.updateData(_loc1_);
         }
      }
   }
}

