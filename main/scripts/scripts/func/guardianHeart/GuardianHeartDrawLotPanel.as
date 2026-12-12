package func.guardianHeart
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class GuardianHeartDrawLotPanel extends CommonWindow
   {
      
      private var m_list:Array;
      
      private var m_grid:F_absGrid;
      
      public function GuardianHeartDrawLotPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid = new F_absGrid(0,m_mainView["fla_gridReward"] as MovieClip);
      }
      
      public function update() : void
      {
         var _loc1_:PropBaseData = null;
         if(!m_mainView)
         {
            return;
         }
         if(m_list.length > 0)
         {
            _loc1_ = GameData.g_propList.getProp(m_list[0][0]);
            _loc1_.curHeapNum = m_list[0][1];
            m_grid.addOrUpdateIcon(_loc1_);
         }
      }
      
      public function setData(param1:Array) : void
      {
         m_list = param1;
         this.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GuardianHeartPanel";
         mainViewClass = "SJ_GuardianHeart_QiYuan";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
   }
}

