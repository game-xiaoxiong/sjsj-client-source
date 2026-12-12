package func.newOrbment
{
   import cfg.Global;
   import control.catchCat.CatchCatModule;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import func.orbment.OrbmentModule;
   import func.orbmentGuide.OrbmentGuideControl;
   import func.orbmentTask.OrbmentTaskModule;
   import func.zhenZhangLiao.ZhenZhangLiaoSend;
   import net.protocol.orbment.Send;
   import ui.newSoulSkill.SkillRecommendView;
   import uiComponent.button.F_tabBar;
   import uiComponent.window.F_window;
   import wx.events.ItemClickEvent;
   
   public class NewOrbmentPanel extends F_window
   {
      
      private var m_pageSkill:NewOrbmentPageSkill;
      
      private var m_pageStone:NewOrbmentPageStone;
      
      private var m_pageStoneResolve:NewOrbmentResolveStonePanel;
      
      private var m_viewTab:F_tabBar;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_btnOrbmentTask:SimpleButton;
      
      private var m_btnStoneWakeUp:SimpleButton;
      
      private var m_btnStoneTask:SimpleButton;
      
      private var m_recommend:SimpleButton;
      
      private var m_timer:Timer;
      
      private var m_mcSkillRecommendPanel:SkillRecommendView;
      
      public function NewOrbmentPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         this.hasMask = true;
         this.m_barType = 2;
         this.moveable = false;
         super.initialize();
         m_resourceList = ["OrbmentPanel"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_mcOrbmentInlay") as MovieClip;
         this.initName();
         super.createChildren();
         if(this.isPopUp)
         {
            this.openInit();
         }
      }
      
      private function initName() : void
      {
         m_pageSkill = new NewOrbmentPageSkill(m_mainView["fla_mcSkill"] as MovieClip);
         m_pageStone = new NewOrbmentPageStone(m_mainView["fla_mcStone"] as MovieClip);
         m_pageStoneResolve = new NewOrbmentResolveStonePanel(m_mainView["fla_mcStoneResolves"] as MovieClip);
         m_btnOrbmentTask = m_mainView["fla_btnOrbmentTask"] as SimpleButton;
         m_btnStoneWakeUp = m_mainView["fla_btnStoneWakeUp"] as SimpleButton;
         m_btnStoneTask = m_mainView["fla_btnStoneTask"] as SimpleButton;
         m_recommend = m_mainView["fla_btnSkillRecommend"] as SimpleButton;
         m_viewTab = new F_tabBar();
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnSkill"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnStone"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnStoneResolve"] as SimpleButton);
         m_viewTab.selectIndex = 2;
         m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         m_timer = new Timer(1,1);
         m_timer.addEventListener("timerComplete",onTimerEnd);
         m_mcSkillRecommendPanel = new SkillRecommendView(m_mainView["fla_mcSkillRecommend"]);
         m_mcSkillRecommendPanel.visible = false;
         CatchCatModule.getInstance().pushMovieClip(57,m_mainView["fla_mcCatchCatUmbrella"] as MovieClip);
         m_btnOrbmentTask.addEventListener("click",onOpenOrbmentTask);
         m_btnStoneWakeUp.addEventListener("click",onOpenStoneWakeUp);
         m_btnStoneTask.addEventListener("click",onOpenStoneTask);
         m_recommend.addEventListener("mouseOver",onRecommendRollOver);
         m_recommend.addEventListener("mouseOut",onRecommendRollOut);
      }
      
      private function onRecommendRollOver(param1:MouseEvent) : void
      {
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(NewOrbmentControl.getInstance().panelData.slotId);
         var _loc2_:int = int(_loc3_ ? _loc3_.ball.orbmentSkill : 0);
         m_mcSkillRecommendPanel.setOrbmentSkillData(_loc3_,_loc2_);
         m_mcSkillRecommendPanel.visible = true;
      }
      
      private function onRecommendRollOut(param1:MouseEvent) : void
      {
         m_mcSkillRecommendPanel.visible = false;
      }
      
      private function onOpenOrbmentTask(param1:MouseEvent) : void
      {
         OrbmentTaskModule.getInstance().openPanel();
      }
      
      private function onOpenStoneWakeUp(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().openWakeUpStonePanel();
      }
      
      private function onOpenStoneTask(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().openSpecialStonePanel();
      }
      
      public function resetOrbmentTask() : void
      {
         this.m_btnOrbmentTask.visible = NewOrbmentControl.getInstance().isOrbmentTaskOpen;
      }
      
      private function onTimerEnd(param1:TimerEvent) : void
      {
         openGuide(13);
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.openInit();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         this.removeAllListener();
      }
      
      override public function windowClose() : void
      {
         NewOrbmentControl.getInstance().closeOrbmentPanel();
      }
      
      private function openInit() : void
      {
         this.addAllListener();
         this.refresh();
         requestSkillRecommend();
         if(this.m_loadCompleted)
         {
            NewOrbmentControl.getInstance().checkGuide(m_viewTab.selectIndex);
         }
      }
      
      private function requestSkillRecommend() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(NewOrbmentControl.getInstance().panelData.slotId);
         if(_loc2_)
         {
            _loc1_ = int(_loc2_.ball.superEvolutionType);
            ZhenZhangLiaoSend.requestSkillRecommend(_loc2_.itemId,2,_loc1_);
         }
      }
      
      public function updateSkillRecommend(param1:Array, param2:Array) : void
      {
         if(m_mcSkillRecommendPanel)
         {
            m_mcSkillRecommendPanel.setRecommendData(param1,param2);
         }
      }
      
      private function addAllListener() : void
      {
         m_viewTab.addEventListener("itemClick",onTabSwitch);
         m_pageSkill.addAllEventListener();
         m_pageStone.addAllEventListener();
         m_pageStoneResolve.addAllEventListener();
         m_btnHelp.addEventListener("click",onClickHelp);
      }
      
      private function removeAllListener() : void
      {
         m_viewTab.removeEventListener("itemClick",onTabSwitch);
         m_pageSkill.removeAllEventListener();
         m_pageStone.removeAllEventListener();
         m_pageStoneResolve.removeAllEventListener();
         m_btnHelp.removeEventListener("click",onClickHelp);
      }
      
      private function onClickHelp(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         openGuide(m_viewTab.selectIndex);
      }
      
      private function onTabSwitch(param1:ItemClickEvent) : void
      {
         NewOrbmentControl.getInstance().setCurrentPanel(param1.index);
      }
      
      public function openGuide(param1:int) : void
      {
         if(m_loadCompleted)
         {
            OrbmentModule.Is_InGuide = true;
            OrbmentGuideControl.getInstance().showGuide(20 + param1);
            Global.g_LocalEvents.addEventListener("Orbment_Guide_End",onGuideEnd);
            m_mainView.addEventListener("click",onClickPanel);
         }
      }
      
      private function onGuideEnd(param1:GameEvent) : void
      {
         OrbmentModule.Is_InGuide = false;
         Global.g_LocalEvents.removeEventListener("Orbment_Guide_End",onGuideEnd);
         m_mainView.removeEventListener("click",onClickPanel);
         if(OrbmentModule.Orbment_Guide == 0 && m_viewTab.selectIndex == 2)
         {
            OrbmentModule.Orbment_Guide = 1;
            Send.requestOpenOrbmentGuide(1);
            m_timer.start();
         }
         else if(OrbmentModule.Orbment_Guide == 1 && m_viewTab.selectIndex == 1)
         {
            OrbmentModule.Orbment_Guide = 2;
            Send.requestOpenOrbmentGuide(2);
         }
      }
      
      private function onClickPanel(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
      }
      
      public function refresh(param1:int = 0) : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         if(NewOrbmentControl.getInstance().panelData.currentShowType != m_viewTab.selectIndex)
         {
            m_viewTab.setSelectIndexWithoutDispatchEvent(NewOrbmentControl.getInstance().panelData.currentShowType);
         }
         this.resetOrbmentTask();
         switch(param1)
         {
            case 0:
               m_pageSkill.refresh();
               m_pageStone.refresh();
               m_pageStoneResolve.refresh();
               break;
            case 1:
               m_pageSkill.refresh();
               break;
            case 2:
               m_pageStone.refresh();
               m_pageStoneResolve.refresh();
               break;
            case 18:
               m_pageSkill.refresh(param1);
               m_pageStoneResolve.refresh();
               break;
            default:
               m_pageSkill.refresh(param1);
               m_pageStone.refresh(param1);
               m_pageStoneResolve.refresh();
         }
      }
      
      public function setResolveDate(param1:int = 0) : void
      {
         m_pageStoneResolve.setResolveDate(param1);
      }
      
      public function cleanResolve() : void
      {
         if(m_mainView)
         {
            m_pageStoneResolve.cleanResolve();
         }
      }
   }
}

