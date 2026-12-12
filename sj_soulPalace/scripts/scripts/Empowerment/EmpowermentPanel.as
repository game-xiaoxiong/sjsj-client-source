package Empowerment
{
   import Empowerment.base.MyExpBar;
   import Empowerment.base.SoulInfoView;
   import cfg.Global;
   import data.vip.VipEvent;
   import event.SoulPalaceEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import module.StaticModule;
   import soulSkill.base.SoulSlotView;
   import uiComponent.button.F_button;
   import wx.core.UIComponent;
   
   public class EmpowermentPanel extends UIComponent
   {
      
      private var m_mainView:MovieClip;
      
      private var m_soulView:SoulSlotView;
      
      private var m_soulInfo:SoulInfoView;
      
      private var m_ExpBar:MyExpBar;
      
      private var m_useExp:F_button;
      
      private var m_closeBtn:F_button;
      
      private var m_yearCardBtn:F_button;
      
      public function EmpowermentPanel()
      {
         super();
         isExclusive = true;
         exclusiveType = EXCLUSIVE_FULLSCREEN;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_SoulEmpowerment_Panel") as MovieClip;
         this.m_soulView = new SoulSlotView(this.m_mainView["fla_mcSoulSlotView"]);
         this.m_soulInfo = new SoulInfoView(this.m_mainView["fla_mcSlouInfo"]);
         this.m_ExpBar = new MyExpBar(this.m_mainView["fla_mcMyExpBar"]);
         this.m_closeBtn = new F_button(this.m_mainView["fla_btnClose"]);
         this.m_closeBtn.addEventListener(MouseEvent.CLICK,this.onCloseBtnClick);
         this.m_yearCardBtn = new F_button(this.m_mainView["fla_btnBuyYearCard"]);
         this.m_useExp = new F_button(this.m_mainView["fla_btnQuickUse"]);
         this.m_yearCardBtn.addEventListener(MouseEvent.CLICK,this.onClickBuyYearCard);
         this.m_soulView.addEventListener(SoulPalaceEvent.SoulSlotChange,this.onSoulSlotChange);
         this.m_useExp.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.pushMovingObject(this.m_mainView["fla_mcMyExpBar"]["fla_mxExpEff"]["fla_mcFullEffect"] as MovieClip);
         this.pushMovingObject(this.m_mainView["fla_mcMyExpBar"]["fla_mcNowExp"]["fla_mcExpEffect"] as MovieClip);
         addElement(this.m_mainView);
      }
      
      public function openInit() : void
      {
         this.m_soulView.openInit();
         this.m_soulInfo.openInit();
         this.m_ExpBar.openInit();
      }
      
      public function onSoulInfoLockChange() : void
      {
         this.m_soulInfo.updateSoulLockState();
      }
      
      private function onSoulSlotChange(param1:Event) : void
      {
         this.m_soulInfo.openInit();
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         StaticModule.energyUseModule.openPanel();
      }
      
      private function onCloseBtnClick(param1:MouseEvent) : void
      {
         EmpowermentControl.getInstance().closePanel();
      }
      
      private function onClickBuyYearCard(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent(VipEvent.CLICK_BUY,4));
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.m_soulInfo.destroy();
         this.m_soulView.destroy();
         this.m_ExpBar.destroy();
      }
   }
}

