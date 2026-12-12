package func.awakeWeaponSystem.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.awakeWeaponSystem.WeaponMaterialDataControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   
   public class BackPackMaterialPanel extends CommonWindow
   {
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_tabBtnVec:Vector.<F_button>;
      
      private var m_tabGroup:F_tabBar;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_curLevel:int = 0;
      
      public function BackPackMaterialPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initGrids();
         initTabBar();
         m_btnPrePage = m_mainView["fla_btnPrePage"];
         m_btnNextPage = m_mainView["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = m_mainView["fla_textPageNum"];
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         updateBy_Level_Page(m_curLevel,m_curPage - 1);
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         updateBy_Level_Page(m_curLevel,m_curPage + 1);
      }
      
      private function updateBy_Level_Page(param1:int, param2:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:PropBaseData = null;
         var _loc7_:Array = WeaponMaterialDataControl.getInstance().getItemArrByType(param1);
         var _loc4_:int = Math.ceil(_loc7_.length / 36);
         if(_loc4_ == 0)
         {
            _loc4_ = 1;
         }
         if(param2 < 1)
         {
            param2 = 1;
         }
         if(param2 > _loc4_)
         {
            param2 = _loc4_;
         }
         m_curPage = param2;
         m_txtPageNum.text = param2 + "/" + _loc4_;
         var _loc3_:int = (param2 - 1) * 36;
         _loc5_ = _loc3_;
         while(_loc5_ < _loc3_ + 36)
         {
            if(_loc5_ >= _loc7_.length)
            {
               m_gridVec[_loc5_ - _loc3_].removeIcon();
            }
            else
            {
               _loc6_ = GameData.g_propList.getProp(_loc7_[_loc5_]);
               _loc6_.curHeapNum = WeaponMaterialDataControl.getInstance().getItemCount(_loc7_[_loc5_]);
               m_gridVec[_loc5_ - _loc3_].addOrUpdateIcon(_loc6_);
               m_gridVec[_loc5_ - _loc3_].addEventListener("SHIFT_CLICK",onGridClick);
            }
            _loc5_++;
         }
      }
      
      private function onGridClick(param1:Event) : void
      {
      }
      
      private function initTabBar() : void
      {
         var _loc1_:int = 0;
         m_tabBtnVec = new Vector.<F_button>();
         m_tabGroup = new F_tabBar();
         _loc1_ = 0;
         while(_loc1_ <= 5)
         {
            m_tabBtnVec.push(new F_button(m_mainView["fla_btnTab" + _loc1_]));
            m_tabGroup.pushButton(m_tabBtnVec[_loc1_]);
            m_tabBtnVec[_loc1_].addEventListener("click",onTabBtnClick);
            _loc1_++;
         }
         m_tabGroup.selectIndex = 1;
      }
      
      private function onTabBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_tabBtnVec.indexOf(F_button(param1.currentTarget));
         m_curLevel = _loc2_;
         updateBy_Level_Page(m_curLevel,1);
      }
      
      private function initGrids() : void
      {
         var _loc3_:F_absGrid = null;
         var _loc1_:String = null;
         var _loc2_:int = 0;
         m_gridVec = new Vector.<F_absGrid>();
         _loc2_ = 1;
         while(_loc2_ <= 36)
         {
            _loc1_ = "fla_mcGrid" + _loc2_.toString();
            _loc3_ = new F_absGrid(_loc2_,m_mainView[_loc1_]);
            m_gridVec.push(_loc3_);
            _loc2_++;
         }
      }
      
      protected function onMouseUpHandler(param1:MouseEvent) : void
      {
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "BackPackMaterial";
         mainViewClass = "BackPackMaterial_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         updateBy_Level_Page(m_curLevel,m_curPage);
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

