package func.pumpkinCity.ui.title
{
   import cfg.Global;
   import flash.display.MovieClip;
   import func.pumpkinCity.data.GhostLevelConfigData;
   import func.pumpkinCity.data.GhostLevelConfigDataItem;
   import uiComponent.window.F_window;
   
   public class GhostTitleIntroduction extends F_window
   {
      
      private const ITEM_NUM:int = 12;
      
      public function GhostTitleIntroduction()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.x = 240;
         this.y = 70;
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["GhostTitleIntroduction"];
      }
      
      override protected function createChildren() : void
      {
         var _loc2_:int = 0;
         var _loc3_:GhostTitleItem = null;
         var _loc1_:GhostLevelConfigDataItem = null;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_GhostTitle_Introduction_Mc") as MovieClip;
         _loc2_ = 1;
         while(_loc2_ <= 12)
         {
            _loc3_ = new GhostTitleItem(m_mainView["fla_mcItem" + _loc2_] as MovieClip);
            _loc1_ = GhostLevelConfigData.getInstance().getGhostLevelInfo(_loc2_);
            _loc3_.data = _loc1_;
            _loc2_++;
         }
         super.createChildren();
      }
   }
}

