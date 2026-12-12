package func.christmas2014
{
   import common.php_interface.PayJs;
   import control.MoneyControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import ui.commonComponent.CommonAnnounceTabPage;
   import ui.commonComponent.CommonSubUI;
   import ui.commonComponent.CommonWindow;
   import ui.shop.ShopControl;
   import ui.topButton.TopButtonControl;
   
   public class Christmas2014PanelControl extends CommonWindow
   {
      
      private static const SUBPAGE_9:int = 1;
      
      private static const SUBPAGE_99:int = 2;
      
      private static const SUBPAGE_399:int = 3;
      
      private static var g_instance:Christmas2014PanelControl;
      
      private var m_subPageDic:Dictionary;
      
      private var m_switchPage:CommonAnnounceTabPage;
      
      private var m_mcBg:MovieClip;
      
      private var m_btnCharge:SimpleButton;
      
      private var m_txtGold:TextField;
      
      private var m_txtDate:TextField;
      
      public function Christmas2014PanelControl(param1:MovieClip = null)
      {
         if(!g_instance)
         {
            super(param1);
            ShopControl.getInstance().pushSpecialMallPanel(this);
            return;
         }
         throw Error("单例");
      }
      
      public static function getInstance() : Christmas2014PanelControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new Christmas2014PanelControl();
         return g_instance;
      }
      
      public function getCurrentIndex() : int
      {
         if(m_switchPage)
         {
            return m_switchPage.currentIndex;
         }
         return -1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         m_mainView.x = -280;
         m_mainView.y = -180;
         super.abs_initChildrenName();
         m_switchPage = new CommonAnnounceTabPage(m_mainView,g_instance,0);
         m_subPageDic = new Dictionary();
         m_subPageDic[1] = new ChristmasSub9(m_switchPage.getSubPage(1),this,1);
         m_subPageDic[2] = new ChristmasSub9(m_switchPage.getSubPage(2),this,2);
         m_subPageDic[3] = new ChristmasSub9(m_switchPage.getSubPage(3),this,3);
         m_mcBg = m_mainView["fla_mcBg"];
         m_mcBg.mouseEnabled = false;
         m_btnCharge = m_mainView["fla_btnCharge"];
         m_btnCharge.addEventListener("click",onCharge);
         m_txtGold = m_mainView["fla_txtGold"];
         m_txtGold.text = "0";
         m_txtDate = m_mainView["fla_txtDate"];
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("CHRISTMAS2014");
         var _loc5_:String = _loc1_["Param4"];
         var _loc4_:Array = _loc5_.split(";");
         _loc2_ = [];
         _loc3_ = [];
         _loc2_ = _loc4_[0].split(",");
         _loc3_ = _loc4_[1].split(",");
         m_txtDate.text = _loc2_[0] + "." + _loc2_[1] + "~" + _loc3_[0] + "." + _loc3_[1];
      }
      
      private function onCharge(param1:MouseEvent) : void
      {
         PayJs.ShowPayView();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Christmas2014";
         mainViewClass = "Christmas2014_MainView_mc";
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
         super.updateWhenMainDataChange();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            (m_subPageDic[_loc1_] as CommonSubUI).readyToUpdate();
            _loc1_++;
         }
         m_txtGold.text = MoneyControl.getInstance().getFormatGold();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         readyToUpdateWhenMainData();
         m_switchPage.setTabPageIndex(1);
      }
   }
}

