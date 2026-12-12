package func.orbment
{
   import cfg.Global;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import func.orbmentGuide.OrbmentGuideControl;
   import net.protocol.orbment.Send;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.window.F_window;
   import wx.events.ItemClickEvent;
   
   public class OrbmentPanel extends F_window
   {
      
      private var m_mcSynthView:OrbmentSynthView;
      
      private var m_mcSoulView:OrbmentSlotView;
      
      private var m_mcInlayView:OrbmentInlayView;
      
      private var m_mcHoleView:OrbmentHoleView;
      
      private var m_viewTab:F_tabBar;
      
      private var m_mcAttrVec:Vector.<OneOrbmentAttrItem>;
      
      private var m_btnHelp:F_button;
      
      private var m_timer:Timer;
      
      public function OrbmentPanel()
      {
         super();
         this.hasMask = true;
         this.m_barType = 2;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_resourceList = ["OrbmentSynth"];
      }
      
      override protected function createChildren() : void
      {
         this.initName();
         super.createChildren();
         if(this.isPopUp)
         {
            this.openInit();
         }
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_Orbment_Mc") as MovieClip;
         m_mcSynthView = new OrbmentSynthView(m_mainView["fla_mcSynthView"] as MovieClip);
         m_mcSoulView = new OrbmentSlotView(m_mainView["fla_mcSoulView"] as MovieClip);
         m_mcInlayView = new OrbmentInlayView(m_mainView["fla_mcInlayView"] as MovieClip);
         m_mcHoleView = new OrbmentHoleView(m_mainView["fla_mcHoleView"] as MovieClip);
         m_viewTab = new F_tabBar();
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnSynth"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnInlay"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnStrengthen"] as SimpleButton);
         m_viewTab.selectIndex = 1;
         m_viewTab.addEventListener("itemClick",onTabChange);
         m_mcAttrVec = new Vector.<OneOrbmentAttrItem>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_mcAttrVec.push(new OneOrbmentAttrItem(m_mainView["fla_mcAttr" + _loc1_] as MovieClip,_loc1_));
            _loc1_++;
         }
         m_btnHelp = new F_button(m_mainView["fla_btnHelp"] as SimpleButton);
         m_btnHelp.addEventListener("click",onClickHelp);
         m_timer = new Timer(1,1);
         m_timer.addEventListener("timerComplete",onTimerEnd);
      }
      
      private function onTimerEnd(param1:TimerEvent) : void
      {
         openGuide(18);
      }
      
      private function onClickHelp(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         openGuide(m_viewTab.selectIndex);
      }
      
      private function onClickPanel(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
      }
      
      override public function show() : void
      {
         super.show();
         openInit();
      }
      
      private function openInit() : void
      {
         this.refresh();
         if(this.m_loadCompleted && OrbmentModule.Orbment_Guide == 0)
         {
            openGuide(1);
         }
      }
      
      public function refresh(param1:int = 0) : void
      {
         if(this.m_loadCompleted)
         {
            if(OrbmentModule.getInstance().hasAnimation)
            {
               this.mouseChildren = false;
            }
            else
            {
               this.mouseChildren = true;
            }
            if(OrbmentModule.getInstance().panelData.currentShowType != m_viewTab.selectIndex)
            {
               m_viewTab.setSelectIndexWithoutDispatchEvent(OrbmentModule.getInstance().panelData.currentShowType);
            }
            switch(param1)
            {
               case 0:
                  this.refreshAttr();
                  this.m_mcSoulView.refresh();
                  this.m_mcSynthView.refresh();
                  this.m_mcInlayView.refresh();
                  this.m_mcHoleView.refresh();
                  break;
               case 1:
                  this.refreshAttr();
                  this.m_mcSynthView.refresh();
                  break;
               case 2:
                  this.refreshAttr();
                  this.m_mcInlayView.refresh();
                  break;
               case 3:
                  this.m_mcHoleView.refresh();
                  break;
               case 4:
                  this.m_mcSynthView.refresh();
                  this.m_mcInlayView.refresh();
                  break;
               case 5:
                  this.m_mcSynthView.refresh();
                  this.m_mcInlayView.refresh();
                  this.m_mcHoleView.refresh();
                  break;
               default:
                  this.refreshAttr();
                  this.m_mcSoulView.refresh();
                  this.m_mcSynthView.refresh();
                  this.m_mcInlayView.refresh();
                  this.m_mcHoleView.refresh();
            }
         }
      }
      
      private function refreshAnimation() : void
      {
         if(OrbmentModule.getInstance().hasAnimation)
         {
            this.m_mainView.mouseChildren = false;
         }
         else
         {
            this.m_mainView.mouseChildren = true;
         }
      }
      
      private function refreshAttr() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = OrbmentModule.getInstance().panelData.slotId;
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(_loc2_);
         SoulAttrCalculater.getInstance().calcAttr(_loc3_.ball);
         _loc1_ = 0;
         while(_loc1_ <= 7)
         {
            m_mcAttrVec[_loc1_].setAttrText(SoulAttrCalculater.getInstance().getFinalAttr(_loc1_));
            m_mcAttrVec[_loc1_].refreshExchangeInfo();
            _loc1_++;
         }
      }
      
      private function openGuide(param1:int) : void
      {
         OrbmentGuideControl.getInstance().showGuide(param1);
         Global.g_LocalEvents.addEventListener("Orbment_Guide_End",onGuideEnd);
         m_mainView.addEventListener("click",onClickPanel);
      }
      
      private function onGuideEnd(param1:GameEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("Orbment_Guide_End",onGuideEnd);
         m_mainView.removeEventListener("click",onClickPanel);
         if(OrbmentModule.Orbment_Guide == 0)
         {
            OrbmentModule.Orbment_Guide = 1;
            Send.requestOpenOrbmentGuide(1);
            m_timer.start();
         }
      }
      
      private function onTabChange(param1:ItemClickEvent) : void
      {
         OrbmentModule.getInstance().setCurrentPanel(param1.index);
      }
      
      override public function windowClose() : void
      {
         OrbmentModule.getInstance().closeOrbmentPanel();
      }
   }
}

