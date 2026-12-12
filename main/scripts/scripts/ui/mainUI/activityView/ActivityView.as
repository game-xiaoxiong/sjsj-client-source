package ui.mainUI.activityView
{
   import control.AchieveControl;
   import control.catchCat.CatchCatModule;
   import control.data.PKKingDanData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import func.dongzhuoExchange.CampActivity;
   import func.dongzhuoExchange.TravelerActivity;
   import func.mallActivity.MallMainViewControl;
   import ui.adventure.AdventureMapContorl;
   import ui.mainUI.MainUIContorl;
   import ui.room.PKKing.PKKingControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_BitmapButton;
   import uiComponent.movieClip.F_page;
   
   public class ActivityView extends F_displayPlugin
   {
      
      private static const BUTTON_NUM:int = 3;
      
      private var m_allData:Array;
      
      private var m_btnArr:Array;
      
      private var m_page:F_page;
      
      public function ActivityView(param1:MovieClip)
      {
         super(param1);
         initData();
         initUI();
      }
      
      private function initData() : void
      {
         m_allData = [];
         m_allData.push({
            "bitmapName":"MainUI_ActivityButton_Camp",
            "callback":CampActivity.getInstance().show
         });
         m_allData.push({
            "bitmapName":"MainUI_ActivityButton_Traveler",
            "callback":TravelerActivity.getInstance().show
         });
         m_allData.push({
            "bitmapName":"MainUI_ActivityButton_Weixin",
            "callback":MainUIContorl.getInstance().openWeixinActivityPanel
         });
         m_allData.push({
            "bitmapName":"MainUI_ActivityButton_Catchcat",
            "callback":CatchCatModule.getInstance().openPanel
         });
         m_allData.push({
            "bitmapName":"MainUI_ActivityButton_Daily",
            "callback":AchieveControl.getInstance().openPanel
         });
         PKKingDanData.instance.IS_SHOW = PKKingControl.getInstance().IS_SHOW;
      }
      
      private function goAdventure() : void
      {
         AdventureMapContorl.getInstance().openToPass(127501);
      }
      
      private function goAdventureLimitTime() : void
      {
         AdventureMapContorl.getInstance().openToPass(127501);
      }
      
      private function goToMall() : void
      {
         MallMainViewControl.getInstance().openToTab(3,3);
      }
      
      private function initUI() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_BitmapButton = null;
         m_btnArr = [];
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new F_BitmapButton();
            _loc1_.x = 0;
            _loc1_.y = 75 * _loc2_ - 10;
            (m_displayObject as MovieClip).addChild(_loc1_);
            m_btnArr.push(_loc1_);
            _loc2_++;
         }
         m_page = new F_page(m_displayObject["fla_mcPage"]);
         m_page.rollAround = true;
         m_page.maxPage = (m_allData.length + 3 - 1) / 3;
         m_page.addEventListener("change",onPageChange);
         this.refreshPage();
      }
      
      private function onPageChange(param1:Event) : void
      {
         this.refreshPage();
      }
      
      private function refreshPage() : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:F_BitmapButton = null;
         var _loc1_:Object = null;
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc3_ = (m_page.currentPage - 1) * 3 + _loc4_;
            _loc2_ = m_btnArr[_loc4_];
            _loc1_ = m_allData[_loc3_];
            if(_loc1_)
            {
               _loc2_.getBitmapData(_loc1_.bitmapName);
               _loc2_.clickCallback = _loc1_.callback;
            }
            else
            {
               _loc2_.getBitmapData(null);
               _loc2_.clickCallback = null;
            }
            _loc4_++;
         }
      }
   }
}

