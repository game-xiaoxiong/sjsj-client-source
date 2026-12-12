package func.dongzhuoExchange
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class TravelerActivity extends CommonWindow
   {
      
      private static var g_instance:TravelerActivity;
      
      private var m_openType:int = 1;
      
      private var m_btns:F_tabBar;
      
      private var m_textTime:F_label;
      
      private var m_compose:TravelerCompose;
      
      private var m_info:TravelerInfo;
      
      private var m_itag:int = 1;
      
      public function TravelerActivity(param1:MovieClip = null)
      {
         super();
      }
      
      public static function getInstance() : TravelerActivity
      {
         if(!g_instance)
         {
            g_instance = new TravelerActivity();
            g_instance.x = 170;
            g_instance.y = 30;
         }
         return g_instance;
      }
      
      public function set openType(param1:int) : void
      {
         m_openType = param1;
      }
      
      public function get openType() : int
      {
         return m_openType;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         m_openType = 1;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_btns.selectIndex = m_openType;
      }
      
      override protected function abs_initClassName() : void
      {
         resourceName = "TravelerActivityChangeUI";
         mainViewClass = "SJ_TravelerActivityChange_Main";
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         m_btns = new F_tabBar();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_btns.pushButton(new F_button(m_mainView["fla_btnTag" + _loc1_] as SimpleButton));
            _loc1_++;
         }
         m_btns.addEventListener("itemClick",onItemClick);
         m_info = new TravelerInfo(m_mainView["fla_mcInfo"]);
         m_compose = new TravelerCompose(m_mainView["fla_mcCompose"]);
         m_textTime = new F_label(m_mainView["fla_textTime"]);
         m_btns.selectIndex = m_itag;
         this.m_textTime.visible = false;
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         var _loc2_:int = int(param1.index);
         if(_loc2_ == 1)
         {
            m_info.setVisible(true);
            m_compose.setVisible(false);
         }
         else
         {
            m_info.setVisible(false);
            m_compose.setVisible(true);
         }
      }
      
      public function set itag(param1:int) : void
      {
         m_itag = param1;
      }
   }
}

