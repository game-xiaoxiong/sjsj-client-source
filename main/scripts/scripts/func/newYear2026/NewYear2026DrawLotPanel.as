package func.newYear2026
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class NewYear2026DrawLotPanel extends CommonWindow
   {
      
      private var m_list:Array;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_mcTitle:MovieClip;
      
      public function NewYear2026DrawLotPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid1 = new F_absGrid(0,m_mainView["fla_grid1"] as MovieClip);
         m_grid2 = new F_absGrid(0,m_mainView["fla_grid2"] as MovieClip);
         m_mcTitle = m_mainView["fla_txtTitle"];
         m_mcTitle.gotoAndStop(1);
      }
      
      public function update() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:PropBaseData = null;
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         if(m_list.length > 0)
         {
            _loc2_ = GameData.g_propList.getProp(m_list[0][0]);
            _loc2_.curHeapNum = m_list[0][1];
            m_grid1.addOrUpdateIcon(_loc2_);
            _loc3_ = GameData.g_propList.getProp(m_list[1][0]);
            _loc3_.curHeapNum = m_list[1][1];
            m_grid2.addOrUpdateIcon(_loc3_);
            _loc1_ = NewYear2026Control.getInstance().randomId();
            m_mcTitle.gotoAndStop(_loc1_);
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
         resourceName = "NewYear2026";
         mainViewClass = "SJ_NewYear2026_DrawLot";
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

