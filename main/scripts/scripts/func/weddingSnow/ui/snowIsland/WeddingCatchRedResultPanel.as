package func.weddingSnow.ui.snowIsland
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class WeddingCatchRedResultPanel extends CommonWindow
   {
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      public function WeddingCatchRedResultPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_gridVec.push(new F_absGrid(_loc1_,m_mainView["fla_grid" + _loc1_]));
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeddingCatchRed";
         mainViewClass = "WeddingCatchRed_Reward_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc2_:int = 0;
         super.updateWhenShow();
         var _loc1_:Vector.<PropBaseData> = m_refreshParam[0][0];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            m_gridVec[_loc2_].addOrUpdateIcon(_loc1_[_loc2_]);
            _loc2_++;
         }
      }
   }
}

