package func.xiLeYuanXiao
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class XiLeYuanXiaoDrawLotPanel extends CommonWindow
   {
      
      private var m_list:Array;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      public function XiLeYuanXiaoDrawLotPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid1 = new F_absGrid(0,m_mainView["fla_grid1"] as MovieClip);
         m_grid2 = new F_absGrid(0,m_mainView["fla_grid2"] as MovieClip);
      }
      
      public function update() : void
      {
         var _loc1_:PropBaseData = null;
         var _loc2_:PropBaseData = null;
         if(!m_mainView)
         {
            return;
         }
         if(m_list.length > 0)
         {
            _loc1_ = GameData.g_propList.getProp(m_list[0][0]);
            _loc1_.curHeapNum = m_list[0][1];
            m_grid1.addOrUpdateIcon(_loc1_);
            _loc2_ = GameData.g_propList.getProp(m_list[1][0]);
            _loc2_.curHeapNum = m_list[1][1];
            m_grid2.addOrUpdateIcon(_loc2_);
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
         resourceName = "XiLeYuanXiaoPanel";
         mainViewClass = "SJ_XiLeYuanXiao_Lot";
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

