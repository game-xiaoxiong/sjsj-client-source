package func.MieMieYear.ui
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import wx.events.ItemClickEvent;
   
   public class MieMieYearPanelAnnounce extends CommonWindow
   {
      
      public static const PARAM_SHOW_INDEX:String = "PARAM_SHOW_INDEX";
      
      public static const PARAM_UPDATE_INDEX:String = "PARAM_UPDATE_INDEX";
      
      private var m_announceSelfLoad:MieMieYearSubPageContainer;
      
      private var m_time2:MovieClip;
      
      private var m_time4:MovieClip;
      
      private var m_bg:MovieClip;
      
      private var m_selectTabIndex:int = -1;
      
      private var m_updateTabIndex:int = -1;
      
      public function MieMieYearPanelAnnounce(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override public function readyToUpdateWhenMainData(... rest) : void
      {
         var _loc2_:Object = null;
         if(rest.length > 0 && rest[0] != null)
         {
            _loc2_ = rest[0];
            for(var _loc3_ in _loc2_)
            {
               switch(_loc3_)
               {
                  case "PARAM_SHOW_INDEX":
                     m_selectTabIndex = _loc2_[_loc3_];
                     break;
                  case "PARAM_UPDATE_INDEX":
                     m_updateTabIndex = _loc2_[_loc3_];
               }
            }
         }
         if(m_selectTabIndex == -1)
         {
            m_selectTabIndex = 4;
         }
         super.readyToUpdateWhenMainData(rest);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 40;
         m_bg = m_mainView["fla_bg"] as MovieClip;
         m_time2 = m_mainView["fla_time2"] as MovieClip;
         m_time4 = m_mainView["fla_time4"] as MovieClip;
         m_announceSelfLoad = new MieMieYearSubPageContainer(m_mainView,this,0);
         m_announceSelfLoad.addEventListener("itemClick",onIndexChange);
         m_time2.visible = false;
         m_bg.visible = false;
      }
      
      private function onIndexChange(param1:ItemClickEvent) : void
      {
         m_selectTabIndex = param1.index;
      }
      
      private function showTime() : void
      {
         m_time2.visible = m_selectTabIndex == 2;
         m_time4.visible = m_selectTabIndex == 4;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MieMieYear";
         mainViewClass = "MieMieYear_MainView_Mc";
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
         if(m_updateTabIndex == -1)
         {
            m_announceSelfLoad.updateSubPage();
         }
         else
         {
            m_announceSelfLoad.updateSubPage(m_updateTabIndex);
         }
         m_announceSelfLoad.setTabPageIndex(m_selectTabIndex);
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

