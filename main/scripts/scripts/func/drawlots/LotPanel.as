package func.drawlots
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import utils.DateManage;
   import utils.LunarTool;
   
   public class LotPanel extends CommonWindow
   {
      
      private var m_list:Array;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_txtDate:TextField;
      
      private var m_mcLots:MovieClip;
      
      private var m_txtLots:MovieClip;
      
      public function LotPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid1 = new F_absGrid(0,m_mainView["fla_grid1"] as MovieClip);
         m_grid2 = new F_absGrid(0,m_mainView["fla_grid2"] as MovieClip);
         m_mcLots = m_mainView["fla_mcDrawLots"];
         m_mcLots.gotoAndStop(1);
         m_txtLots = m_mainView["fla_txtDrawLots"];
         m_txtLots.gotoAndStop(1);
         m_txtDate = m_mainView["fla_txtDate"];
         m_txtDate.text = "";
      }
      
      public function update() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc7_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:Date = null;
         var _loc6_:Number = NaN;
         var _loc8_:Object = null;
         if(!m_mainView)
         {
            return;
         }
         if(m_list.length > 0)
         {
            _loc2_ = GameData.g_propList.getProp(m_list[0][0]);
            _loc2_.curHeapNum = m_list[0][1];
            m_grid1.addOrUpdateIcon(_loc2_);
            _loc7_ = GameData.g_propList.getProp(m_list[1][0]);
            _loc7_.curHeapNum = m_list[1][1];
            m_grid2.addOrUpdateIcon(_loc7_);
            _loc4_ = DrawLotsControl.getInstance().randomLotCategoryId();
            _loc5_ = DrawLotsControl.getInstance().randomLotDescId();
            _loc1_ = _loc5_ + 4 * (_loc4_ - 1);
            m_mcLots.gotoAndStop(_loc4_);
            m_txtLots.gotoAndStop(_loc1_);
            _loc3_ = DateManage.getInstance().getTime();
            _loc6_ = Number(DateManage.getInstance().getCheckedNowTime().time);
            _loc8_ = LunarTool.timestampToLunar(_loc6_);
            m_txtDate.text = (_loc3_.month + 1).toString() + "月" + _loc3_.date.toString() + "日 " + _loc8_.fullLunar;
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
         resourceName = "DrawLotsPanel";
         mainViewClass = "SJ_DrawLots_Lot";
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

