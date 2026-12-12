package ui.activity
{
   import cfg.Global;
   import control.activity.IFieldGuide;
   import control.activity.IMidAutumn;
   import control.activity.ITeacherGift;
   import control.activity.ItanabataControl;
   import cookie.CacheData;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.Poster.FirstRechargeControl;
   import func.handBook.HandBookModule;
   import func.latestActivity.LatestActivityControl;
   import func.nation.invest.NationInvestControl;
   import func.orbmentTask.OrbmentTaskModule;
   import module.ModuleManager;
   import ui.prompt.PromptControl;
   import ui.soulforcepost.SoulForcePostControl;
   import ui.tanabata.TanabataAnimation;
   import ui.topButton.TopButtonControl;
   import utils.DateManage;
   
   public class ActivityButtonContorl
   {
      
      private static var m_instance:ActivityButtonContorl;
      
      private var m_drumsBtn:SimpleButton;
      
      private var m_dragonBtn:SimpleButton;
      
      private var m_exchangeBtn:SimpleButton;
      
      private var m_teacherGift:SimpleButton;
      
      private var m_midAutumnBtn:SimpleButton;
      
      private var m_soulForceBtn:SimpleButton;
      
      private var m_orbmentTaskBtn:SimpleButton;
      
      private var m_hotActivityBtn:SimpleButton;
      
      private var m_nationInvestBtn:SimpleButton;
      
      private var m_childrensDayBtn:SimpleButton;
      
      private var m_handbookBtn:SimpleButton;
      
      private var m_sportsBtn:SimpleButton;
      
      private var m_anniversaryBtn:SimpleButton;
      
      private var m_tanabataControl:ItanabataControl;
      
      public function ActivityButtonContorl()
      {
         super();
      }
      
      public static function getInstance() : ActivityButtonContorl
      {
         if(!m_instance)
         {
            m_instance = new ActivityButtonContorl();
         }
         return m_instance;
      }
      
      private function onSoulForceClick(param1:MouseEvent) : void
      {
         SoulForcePostControl.getInstance().openSoulForcePanel();
      }
      
      public function pushTeacherGiftBtn() : void
      {
         if(!m_teacherGift)
         {
            m_teacherGift = TopButtonControl.getInstance().getButton(21) as SimpleButton;
            m_teacherGift.addEventListener("click",onTeacherGiftClick);
         }
         TopButtonControl.getInstance().addDynamicBtn(21,m_teacherGift);
      }
      
      public function popTeacherGiftBtn() : void
      {
         if(m_teacherGift)
         {
            m_teacherGift.removeEventListener("click",onTeacherGiftClick);
            TopButtonControl.getInstance().removeDynamicButton(21);
         }
      }
      
      private function onTeacherGiftClick(param1:MouseEvent) : void
      {
         FirstRechargeControl.getInstance().openPanel();
      }
      
      protected function onDragonBtnClick(param1:MouseEvent) : void
      {
         LatestActivityControl.getInstance().openLatestActivityPanel();
      }
      
      private function onOpenSports(param1:MouseEvent) : void
      {
      }
      
      public function onOpenHandBook(param1:MouseEvent) : void
      {
         HandBookModule.getInstance().openPanel();
      }
      
      public function hideOrbmentTaskBtn() : void
      {
         TopButtonControl.getInstance().removeButton(15);
      }
      
      private function onDrumsBtnClick(param1:MouseEvent) : void
      {
         LatestActivityControl.getInstance().openLatestActivityPanel();
      }
      
      private function onOrbmentTaskBtnClick(param1:MouseEvent) : void
      {
         OrbmentTaskModule.getInstance().openPanel();
      }
      
      private function onInvest(param1:MouseEvent) : void
      {
         NationInvestControl.getInstance().autoChooseToOpen();
      }
      
      public function pushMidAutumnBtn() : void
      {
         if(!m_midAutumnBtn)
         {
            m_midAutumnBtn = Global.g_ResourcesManager.getResForDisObj("SJ_MidAutumn_btn") as SimpleButton;
            m_midAutumnBtn.addEventListener("click",onMidAutumnClick);
         }
         TopButtonControl.getInstance().addOrRemoveMidAutumn(true,m_midAutumnBtn);
      }
      
      private function onAnniversaryButton(param1:MouseEvent) : void
      {
      }
      
      private function onMidAutumnClick(param1:MouseEvent = null) : void
      {
      }
      
      public function onHotActivityClick(param1:MouseEvent) : void
      {
      }
      
      public function pushExchangeBtn() : void
      {
      }
      
      private function onPlayTanabata(param1:Event) : void
      {
         TanabataAnimation.getInstance().openPanel();
      }
      
      private function onExchangeBtnClick(param1:MouseEvent) : void
      {
         PromptControl.getInstance().debugText("打开喜鹊兑换，今天的日期是：" + DateManage.getInstance().getCheckedTime().dateUTC + "日");
         if(CacheData.getInstance().TanabataMovieState != 2)
         {
            if(DateManage.getInstance().getCheckedTime().dateUTC == 23)
            {
               TanabataAnimation.getInstance().openPanel();
               CacheData.getInstance().TanabataMovieState = 2;
            }
         }
         else
         {
            PromptControl.getInstance().debugText("之前已经打开过七夕动画。");
         }
         var _loc2_:ItanabataControl = ModuleManager.getInstance().getModule(ItanabataControl) as ItanabataControl;
         _loc2_.openExchange();
      }
      
      public function openEXchangePanel() : void
      {
         onExchangeBtnClick(null);
      }
      
      public function openDrumsPanel() : void
      {
         onDrumsBtnClick(null);
      }
      
      public function openTeacherGifePanel() : void
      {
         onTeacherGiftClick(null);
      }
      
      public function openFieldGuidePanel() : void
      {
         var _loc1_:IFieldGuide = ModuleManager.getInstance().getModule(IFieldGuide) as IFieldGuide;
         _loc1_.openFieldGuidePanel();
      }
      
      public function openMakeMidAutunm() : void
      {
         onMidAutumnClick();
      }
   }
}

