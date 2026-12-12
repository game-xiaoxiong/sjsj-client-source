package ui.mainUI
{
   import cfg.Global;
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import data.vip.VipEvent;
   import event.GameEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.GlowFilter;
   import ui.WindowNotClose;
   import ui.mainUI.activityView.ActivityView;
   import ui.mainUI.activityView.SoulViewSimple;
   import ui.mainUI.base.VitBar;
   import uiComponent.button.F_mcButton;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.easing.TweenUtil;
   import wx.events.ItemClickEvent;
   
   public class CharacterPanel extends WindowNotClose
   {
      
      public static const FILTER_GREY_COLOR:Array = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
      
      private const TabName:Array = ["role","soul","activity"];
      
      private var m_panel:MovieClip;
      
      private var m_roleView:RoleView;
      
      private var m_soulView:SoulViewSimple;
      
      private var m_activityView:ActivityView;
      
      private var m_vitBar:VitBar;
      
      private var m_tip1:F_itemTip;
      
      private var m_tip2:F_itemTip;
      
      private var m_tip3:F_itemTip;
      
      private var m_chatHolder:MovieClip;
      
      private var m_btnRename:SimpleButton;
      
      private var m_competeLevelIcon:CompeteLevelIcon;
      
      private var m_mcGPIconHolder:MovieClip;
      
      private var m_mcGPIconHolderButton:F_mcButton;
      
      private var m_GPIconBitmap:ResetBitmap;
      
      private var m_btnHide:SimpleButton;
      
      private var m_btnShow:SimpleButton;
      
      public function CharacterPanel(param1:MovieClip)
      {
         super();
         m_panel = param1;
         layer = 7;
         initUI();
      }
      
      private function initUI() : void
      {
         m_roleView = new RoleView(m_panel["fla_mcRoleView"]);
         m_soulView = new SoulViewSimple(m_panel["fla_mcSoulView"]);
         m_activityView = new ActivityView(m_panel["fla_mcActivityView"]);
         m_vitBar = new VitBar(m_panel["fla_mcVit"]);
         m_btnRename = m_panel["fla_btnRename"] as SimpleButton;
         m_btnRename.addEventListener("click",onRenameClick);
         m_mcGPIconHolder = m_panel["fla_mcGPIconHolder"] as MovieClip;
         m_mcGPIconHolderButton = new F_mcButton(m_mcGPIconHolder,[new GlowFilter(16776960)]);
         m_mcGPIconHolderButton.buttonMode = true;
         m_competeLevelIcon = new CompeteLevelIcon(m_panel["fla_mcRoleView"]["fla_mcBtnCompeteLevel"]);
         addElement(m_panel);
         this.updataVip();
         m_mcGPIconHolderButton.addEventListener("click",onGPClick);
         Global.g_LocalEvents.addEventListener("LevelUpdate",onGPUpdate);
         Global.g_LocalEvents.addEventListener("StatusUpdate",onGPUpdate);
         m_btnShow = m_panel["fla_btnShow"];
         m_btnHide = m_panel["fla_btnHide"];
         this.updateBtnStatus(false);
         m_btnShow.addEventListener("click",onShowClick);
         m_btnHide.addEventListener("click",onHideClick);
         m_chatHolder = m_panel["fla_mcChatHolder"] as MovieClip;
         m_roleView.visible = false;
         m_soulView.visible = false;
         m_activityView.visible = false;
         m_roleView.visible = true;
         m_roleView.openInit();
         m_soulView.visible = true;
         m_soulView.openInit();
      }
      
      private function onShowClick(param1:MouseEvent) : void
      {
         TweenUtil.tweenTo(this.m_panel,0.5,{
            "x":0,
            "onComplete":onShowComplete
         });
      }
      
      private function onHideClick(param1:MouseEvent) : void
      {
         TweenUtil.tweenTo(this.m_panel,0.5,{
            "x":-280,
            "onComplete":onHidenComplete
         });
      }
      
      private function onHidenComplete(param1:*) : void
      {
         m_btnShow.visible = true;
         m_btnHide.visible = false;
      }
      
      private function onShowComplete(param1:*) : void
      {
         m_btnShow.visible = false;
         m_btnHide.visible = true;
      }
      
      private function onRenameClick(param1:MouseEvent) : void
      {
         MainUIContorl.getInstance().openRenamePanel();
      }
      
      public function addChatUI(param1:DisplayObject) : void
      {
         m_chatHolder.addChild(param1);
      }
      
      private function onGPUpdate(param1:VipEvent) : void
      {
         this.updataVip();
      }
      
      private function onGPClick(param1:MouseEvent) : void
      {
         GPControl.getInstance().openPanel();
      }
      
      public function set selectIndex(param1:int) : void
      {
      }
      
      public function setTabIndex(param1:int) : void
      {
         m_roleView.visible = false;
         m_soulView.visible = false;
         m_activityView.visible = false;
         m_roleView.visible = true;
         m_roleView.openInit();
         m_soulView.visible = true;
         m_soulView.openInit();
      }
      
      private function onTabClick(param1:ItemClickEvent) : void
      {
         if(param1.index == 2)
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("GUIDE_CHOOSE_SOUL_BUTTON"));
         }
         m_roleView.visible = false;
         m_soulView.visible = false;
         m_activityView.visible = false;
         m_roleView.visible = true;
         m_roleView.openInit();
         m_soulView.visible = true;
         m_soulView.openInit();
      }
      
      public function updateSoulSlotView() : void
      {
         if(m_soulView && m_soulView.visible)
         {
            m_soulView.updateSoulSlot();
         }
      }
      
      public function getEmptySlot() : int
      {
         return 0;
      }
      
      public function updataVip() : void
      {
         if(!this.m_GPIconBitmap)
         {
            this.m_GPIconBitmap = new ResetBitmap();
            this.m_mcGPIconHolder.addChild(this.m_GPIconBitmap);
         }
         this.m_GPIconBitmap.getBitmapDataByStr(GPControl.getInstance().getMyGPIcon());
         if(!GPControl.getInstance().IAmGP)
         {
            this.m_GPIconBitmap.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            this.m_GPIconBitmap.filters = null;
         }
      }
      
      public function updateBtnStatus(param1:Boolean) : void
      {
         this.m_btnHide.visible = param1;
         this.m_btnShow.visible = param1;
         if(param1)
         {
            this.m_btnShow.visible = false;
         }
         else
         {
            this.m_panel.x = 0;
         }
      }
   }
}

