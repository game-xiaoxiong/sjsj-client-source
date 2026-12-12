package func.Poster
{
   import cfg.Global;
   import cookie.CacheData;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.mallActivity.MallMainViewControl;
   import module.ModuleWithProgressBar;
   import ui.newGuide.NewGuideControl;
   import uiComponent.window.F_window;
   import utils.DateManage;
   
   public class PKposter extends ModuleWithProgressBar
   {
      
      private static var m_instance:PKposter;
      
      private const POSTER_NUM:int = 1;
      
      private var m_window:F_window;
      
      private var m_openBtn:SimpleButton;
      
      private var m_type:int;
      
      public function PKposter()
      {
         super();
      }
      
      public static function getInstance() : PKposter
      {
         if(!m_instance)
         {
            m_instance = new PKposter();
         }
         return m_instance;
      }
      
      override public function init() : void
      {
         m_barType = 2;
         m_type = Math.random() * 1;
         switch(m_type)
         {
            case 0:
               loadSwf("Poster_PK",false);
               loadSwf("NewsPaper_GhostSuit",true);
         }
      }
      
      override public function onloadingCompleted() : void
      {
         var _loc2_:MovieClip = null;
         super.onloadingCompleted();
         _loc2_ = Global.g_ResourcesManager.getResForDisObj("SJ_Poster_PK20120920") as MovieClip;
         var _loc1_:SimpleButton = _loc2_["fla_btnClose"] as SimpleButton;
         switch(m_type)
         {
            case 0:
               _loc2_ = Global.g_ResourcesManager.getResForDisObj("SJ_NewsPaper_GhostSuit") as MovieClip;
         }
         _loc2_.addChild(_loc1_);
         m_window = new F_window(_loc2_);
         m_window.closeBtn = _loc1_;
         m_window.move(180,65);
         m_window.hasMask = true;
         m_window.layer = 9;
         m_openBtn = _loc2_["activityBtn"] as SimpleButton;
         if(m_openBtn)
         {
            m_openBtn.addEventListener("click",onClickBtn1);
         }
         m_openBtn = _loc2_["activityBtn2"] as SimpleButton;
         if(m_openBtn)
         {
            m_openBtn.addEventListener("click",onClickBtn2);
         }
         if(m_isOpen)
         {
            openPanel();
         }
      }
      
      private function onClickBtn1(param1:MouseEvent) : void
      {
         if(m_window && m_window.isPopUp)
         {
            m_window.hide();
         }
         MallMainViewControl.getInstance().openToTab(3,3);
      }
      
      private function onClickBtn2(param1:MouseEvent) : void
      {
         if(m_window && m_window.isPopUp)
         {
            m_window.hide();
         }
         MallMainViewControl.getInstance().openToTab(3,3);
      }
      
      public function tryOpen(param1:Boolean = true) : void
      {
         var _loc4_:* = null;
         var _loc3_:int = 0;
         var _loc2_:Number = Number(DateManage.getFutureDay(4).dateUTC);
         if(CacheData.getInstance().PKPosterDate == _loc2_)
         {
            return;
         }
         var _loc5_:int = int(GameData.me.maxSoulLevel);
         if(_loc5_ >= 30 && !NewGuideControl.getInstance().isInGuide())
         {
            openPanel();
         }
         else if(param1)
         {
            Global.g_LocalEvents.addEventListener("SOUL_LIST_CHANGED",onSoulListChange);
         }
      }
      
      private function onSoulListChange(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("SOUL_LIST_CHANGED",onSoulListChange);
         tryOpen(false);
      }
      
      override public function openPanel() : void
      {
         writeCache();
      }
      
      private function writeCache() : void
      {
         var _loc1_:Number = Number(DateManage.getFutureDay(4).dateUTC);
         CacheData.getInstance().PKPosterDate = _loc1_;
      }
   }
}

