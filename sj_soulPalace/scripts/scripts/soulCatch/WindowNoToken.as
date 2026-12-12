package soulCatch
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.hunterSoul.HunterDataModel;
   import data.propData.PropBaseData;
   import event.SoulPalaceEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class WindowNoToken extends F_window
   {
      
      private var m_upper:F_label;
      
      private var m_lower:F_label;
      
      private var m_middle:F_label;
      
      private var m_type:int;
      
      private var m_id:int;
      
      private var m_buyButton:SimpleButton;
      
      private var m_okButton:SimpleButton;
      
      private var m_cancelButton:SimpleButton;
      
      private var m_closeButton:SimpleButton;
      
      private var m_goButton:SimpleButton;
      
      private var m_icon:ResetBitmap;
      
      private var m_target:PropBaseData;
      
      public function WindowNoToken()
      {
         super();
      }
      
      public function updateData(param1:int, param2:String, param3:int) : void
      {
         this.m_type = param1;
         this.m_id = param3;
         if(this.m_type == 1)
         {
            this.m_upper.text = "您的行酒令数量不足，需要马上购买吗？";
            this.m_lower.text = "PS：在战魂殿战胜武魂即可获得行酒令哦～";
            this.m_upper.visible = true;
            this.m_lower.visible = true;
            this.m_buyButton.visible = true;
            this.m_goButton.visible = true;
            this.m_okButton.visible = false;
            this.m_cancelButton.visible = false;
            m_mainView["fla_bmpWine"].visible = true;
            this.m_middle.visible = false;
         }
         else
         {
            this.m_middle.htmlText = "在战魂殿战胜<font color=\'#ff0000\'>" + param2 + "</font>才能开启猎魂模式";
            this.m_middle.visible = true;
            this.m_upper.visible = false;
            this.m_lower.visible = false;
            this.m_buyButton.visible = false;
            this.m_goButton.visible = false;
            this.m_okButton.visible = true;
            this.m_cancelButton.visible = true;
            m_mainView["fla_bmpWine"].visible = false;
         }
         this.openInit();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_No_Token") as MovieClip;
         this.m_okButton = m_mainView["fla_btnOK"] as SimpleButton;
         this.m_closeButton = m_mainView["fla_btnClose"] as SimpleButton;
         this.m_cancelButton = m_mainView["fla_btnCancel"] as SimpleButton;
         this.m_buyButton = m_mainView["fla_btnBuyToken"] as SimpleButton;
         this.m_goButton = m_mainView["fla_btnGoPalace"] as SimpleButton;
         this.m_upper = new F_label(m_mainView["fla_textDesc1"]);
         this.m_lower = new F_label(m_mainView["fla_textDesc2"]);
         this.m_middle = new F_label(m_mainView["fla_textDesc3"]);
         this.m_icon = new ResetBitmap();
         m_mainView["fla_bmpWine"].addChild(this.m_icon);
         super.createChildren();
      }
      
      override protected function measure() : void
      {
         measuredHeight = 215;
         measuredWidth = 276;
      }
      
      private function openInit() : void
      {
         this.m_okButton.addEventListener(MouseEvent.CLICK,this.onOkBtnClick);
         this.m_goButton.addEventListener(MouseEvent.CLICK,this.onOkBtnClick);
         this.m_cancelButton.addEventListener(MouseEvent.CLICK,this.onCancelBtnClick);
         this.m_closeButton.addEventListener(MouseEvent.CLICK,this.onCancelBtnClick);
         this.m_buyButton.addEventListener(MouseEvent.CLICK,this.onBuyBtnClick);
         CatchControl.getInstance().dispatchEvent(new Event(SoulPalaceEvent.DisableKeys));
      }
      
      private function onOkBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(GameData.me.slotID == 0)
         {
            _loc2_ = new PromptMsgCanCallBack("需要有武魂出战方能进入战魂。","提示",PromptWindowControl.PROMPT_TYPE_OK,null);
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         HunterDataModel.getInstance().setPalaceAndType(HunterDataModel.HUNTER_SOUL_NORMAL,this.m_id);
         ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
         sj_soulPalace.getInstance().closePanel();
         CatchControl.getInstance().closePanel();
         this.windowClose();
      }
      
      private function onBuyBtnClick(param1:MouseEvent) : void
      {
         Global.g_ShopControl.openBuyItemWindowByIndex(65);
         this.windowClose();
      }
      
      private function onCancelBtnClick(param1:MouseEvent) : void
      {
         this.windowClose();
      }
      
      override public function windowClose() : void
      {
         CatchControl.getInstance().closeWindowNoToken();
         CatchControl.getInstance().dispatchEvent(new Event(SoulPalaceEvent.EnableKeys));
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.m_okButton.removeEventListener(MouseEvent.CLICK,this.onOkBtnClick);
         this.m_cancelButton.removeEventListener(MouseEvent.CLICK,this.onCancelBtnClick);
         this.m_closeButton.removeEventListener(MouseEvent.CLICK,this.onCancelBtnClick);
      }
   }
}

