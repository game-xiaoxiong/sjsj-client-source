package newFunc.beastWordMap
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class BeastActivityPassPanel extends CommonWindow
   {
      
      private var exchBtnList:Array;
      
      private var passIdArr:Array = [290442,290452,290462];
      
      private var propIdArr:Array = [[610017,1],[18561,10],[610017,1],[18561,13],[610017,1],[18561,16]];
      
      public function BeastActivityPassPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_button = null;
         var _loc4_:F_absGrid = null;
         var _loc3_:PropBaseData = null;
         super.abs_initChildrenName();
         exchBtnList = [];
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            if(_loc2_ < 3)
            {
               _loc1_ = new F_button(m_mainView["fla_btn" + _loc2_]);
               _loc1_.addEventListener("click",onExchang);
               exchBtnList.push(_loc1_);
            }
            _loc4_ = new F_absGrid(0,m_mainView["fla_grid" + _loc2_]);
            _loc3_ = GameData.g_propList.getProp(propIdArr[_loc2_][0]);
            _loc3_.curHeapNum = propIdArr[_loc2_][1];
            _loc4_.addOrUpdateIcon(_loc3_);
            _loc2_++;
         }
      }
      
      private function onExchang(param1:MouseEvent) : void
      {
         var _loc2_:int = exchBtnList.indexOf(F_button(param1.currentTarget));
         AdventureMapContorl.getInstance().openToPass(passIdArr[_loc2_]);
         hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "BeastWorld";
         mainViewClass = "BeastActivityPanel";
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
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

