package func.barracks.godCamp.ui
{
   import flash.display.MovieClip;
   import func.barracks.data.GodCampIconConfigData;
   import func.barracks.data.GodCampIconConfigDataItem;
   import func.barracks.godCamp.GodCampControl;
   import ui.commonComponent.CommonPageControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class GodCampIconPanel extends GodCampBasePanel
   {
      
      private var m_iconHolder:GodCampIconHolder;
      
      private var m_tabBar:F_tabBar;
      
      private var m_pageControl:CommonPageControl;
      
      private var m_btnSave:GodCampFuncBtn;
      
      private var m_mcBmp:GodCampBmpHolder;
      
      public function GodCampIconPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function get iconHolder() : GodCampIconHolder
      {
         return m_iconHolder;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_iconHolder = new GodCampIconHolder(m_mainView["fla_mcIcon"],this,0);
         m_tabBar = new F_tabBar();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_tabBar.pushButton(new F_button(m_mainView["fla_btn" + _loc1_]));
            m_tabBar.addEventListener("itemClick",_clickTab);
            _loc1_++;
         }
         m_pageControl = new CommonPageControl(m_mainView,this,0);
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            m_pageControl.pushPageItem(new GodCampBmpHolder(m_mainView["fla_mcBmpHolder" + _loc2_],this,_loc2_));
            _loc2_++;
         }
         m_btnSave = new GodCampFuncBtn(m_mainView["fla_btnSave"],23);
      }
      
      protected function _clickTab(param1:ItemClickEvent) : void
      {
         var _loc2_:int = int(param1.index);
         GodCampControl.getInstance().myGodCampIconData.selectedIconType = _loc2_;
         m_pageControl.dataLength = GodCampIconConfigData.getInstance().getIconType(_loc2_).length;
         m_pageControl.abs_update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodCamp_Icon";
         mainViewClass = "GodCamp_Icon_MainView";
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
         var _loc1_:int = 0;
         var _loc3_:GodCampIconConfigDataItem = null;
         super.updateWhenMainDataChange();
         var _loc2_:Array = GodCampControl.getInstance().myGodCampIconData.currentIndexArr;
         _loc1_ = 1;
         while(_loc1_ < _loc2_.length)
         {
            _loc3_ = GodCampIconConfigData.getInstance().getItem(_loc2_[_loc1_]);
            m_iconHolder.setIcon(_loc1_,_loc3_);
            _loc1_++;
         }
         m_btnSave.updateParamArr(m_iconHolder);
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         var _loc1_:int = GodCampControl.getInstance().myGodCampIconData.selectedIconType;
         m_pageControl.dataLength = GodCampIconConfigData.getInstance().getIconType(_loc1_).length;
         m_pageControl.abs_update();
      }
   }
}

