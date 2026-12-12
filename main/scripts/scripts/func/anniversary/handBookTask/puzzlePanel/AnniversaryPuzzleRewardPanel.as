package func.anniversary.handBookTask.puzzlePanel
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import func.anniversary.handBookTask.AnniversaryHandBookControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.window.F_window;
   
   public class AnniversaryPuzzleRewardPanel extends F_window
   {
      
      private const ICON_NUM:int = 12;
      
      public function AnniversaryPuzzleRewardPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = false;
         moveable = true;
         m_barType = 2;
         m_resourceList = ["AnniversaryPanel"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_Puzzle_Reward_Mc") as MovieClip;
         m_mainView.x = 152;
         m_mainView.y = 70;
         initName();
         super.createChildren();
      }
      
      private function initName() : void
      {
         var _loc2_:int = 0;
         var _loc4_:F_absGrid = null;
         var _loc3_:PropBaseData = null;
         var _loc1_:AnniversaryHandBookControl = AnniversaryHandBookControl.getInstance();
         _loc2_ = 1;
         while(_loc2_ <= 12)
         {
            _loc4_ = new F_absGrid(_loc2_,m_mainView["fla_mcIcon" + _loc2_] as MovieClip);
            _loc3_ = _loc1_.getPuzzleRewardById(30032 + _loc2_);
            _loc4_.addOrUpdateIcon(_loc3_);
            _loc2_++;
         }
      }
   }
}

