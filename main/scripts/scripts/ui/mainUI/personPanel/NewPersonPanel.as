package ui.mainUI.personPanel
{
   import cfg.Global;
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import data.vip.VipEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.GlowFilter;
   import func.VeteranReturn.VeteranReturnControl;
   import func.emojiSystem.EmojiSystemControl;
   import func.fashionRoom.FashionRoomControl;
   import func.passTitle.PassTitleControl;
   import ui.WindowNotClose;
   import ui.mainUI.CompeteLevelIcon;
   import ui.mainUI.MainUIContorl;
   import ui.mainUI.base.VitBar;
   import uiComponent.button.F_mcButton;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class NewPersonPanel extends WindowNotClose
   {
      
      public static const FILTER_GREY_COLOR:Array = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
      
      private const TabName:Array = ["role","soul","activity"];
      
      private var m_panel:MovieClip;
      
      private var m_soulView:NewSoulViewSimple;
      
      private var m_vitBar:VitBar;
      
      private var m_tip1:F_itemTip;
      
      private var m_tip2:F_itemTip;
      
      private var m_tip3:F_itemTip;
      
      private var m_btnRename:SimpleButton;
      
      private var m_btnRoom:SimpleButton;
      
      private var m_btnEmoji:SimpleButton;
      
      private var m_btnTitle:SimpleButton;
      
      private var m_btnVeteranReturn:SimpleButton;
      
      private var m_mcReturnRed:MovieClip;
      
      private var m_competeLevelIcon:CompeteLevelIcon;
      
      private var m_mcGPIconHolder:MovieClip;
      
      private var m_mcGPIconHolderButton:F_mcButton;
      
      private var m_GPIconBitmap:ResetBitmap;
      
      public function NewPersonPanel(param1:MovieClip)
      {
         super();
         m_panel = param1;
         layer = 7;
         initUI();
      }
      
      private function initUI() : void
      {
         m_soulView = new NewSoulViewSimple(m_panel["fla_mcSoulView"]);
         m_vitBar = new VitBar(m_panel["fla_mcVit"]);
         m_btnRename = m_panel["fla_btnRename"] as SimpleButton;
         m_btnRename.addEventListener("click",onRenameClick);
         m_btnRoom = m_panel["fla_btnRoom"] as SimpleButton;
         m_btnRoom.addEventListener("click",onOpenFashionRoom);
         m_btnTitle = m_panel["fla_btnTitle"] as SimpleButton;
         m_btnTitle.addEventListener("click",onOpenTitle);
         m_btnEmoji = m_panel["fla_btnEmoji"] as SimpleButton;
         m_btnEmoji.addEventListener("click",onOpenEmojiRoom);
         m_btnVeteranReturn = m_panel["fla_btnVeteranReturn"] as SimpleButton;
         m_btnVeteranReturn.addEventListener("click",onVeteranReturn);
         m_btnVeteranReturn.visible = false;
         m_mcReturnRed = m_panel["fla_mcReturnRed"];
         m_mcReturnRed.mouseChildren = false;
         m_mcReturnRed.mouseEnabled = false;
         m_mcReturnRed.visible = false;
         m_mcGPIconHolder = m_panel["fla_mcGPIconHolder"] as MovieClip;
         m_mcGPIconHolderButton = new F_mcButton(m_mcGPIconHolder,[new GlowFilter(16776960)]);
         m_mcGPIconHolderButton.buttonMode = true;
         m_mcGPIconHolder.scaleX = 0.8;
         m_mcGPIconHolder.scaleY = 0.8;
         m_competeLevelIcon = new CompeteLevelIcon(m_panel["fla_mcBtnCompeteLevel"]);
         addElement(m_panel);
         this.updataVip();
         m_mcGPIconHolderButton.addEventListener("click",onGPClick);
         Global.g_LocalEvents.addEventListener("LevelUpdate",onGPUpdate);
         Global.g_LocalEvents.addEventListener("StatusUpdate",onGPUpdate);
         Global.g_LocalEvents.addEventListener("player_veteran_return_change",showReturnIcon);
         showReturnIcon(null);
         m_soulView.visible = false;
         m_soulView.visible = true;
         m_soulView.openInit();
      }
      
      public function showReturnIcon(param1:LocalEvent = null) : void
      {
         if(VeteranReturnControl.getInstance().isReturn == 1 && VeteranReturnControl.getInstance().day < 31)
         {
         }
      }
      
      private function onRenameClick(param1:MouseEvent) : void
      {
         MainUIContorl.getInstance().openRenamePanel();
      }
      
      private function onOpenEmojiRoom(param1:MouseEvent) : void
      {
         EmojiSystemControl.getInstance().openPanel();
      }
      
      private function onOpenFashionRoom(param1:MouseEvent) : void
      {
         FashionRoomControl.getInstance().openPanel();
      }
      
      private function onOpenTitle(param1:MouseEvent) : void
      {
         PassTitleControl.getInstance().openPanel();
      }
      
      private function onVeteranReturn(param1:MouseEvent) : void
      {
         VeteranReturnControl.getInstance().checkOpenPanel();
      }
      
      private function onGPUpdate(param1:VipEvent) : void
      {
         this.updataVip();
      }
      
      private function onGPClick(param1:MouseEvent) : void
      {
         GPControl.getInstance().openPanel();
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
   }
}

