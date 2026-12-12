package ui.preventIndulge
{
   import cfg.Global;
   import cfg.GlobalResource;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimitNewGuideAll;
   import control.ui.UILoginControl;
   import data.GameData;
   import event.GameEvent;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import ui.base.XyTextButton;
   import ui.base.XyTitleWindow;
   
   public class PanelLockScreen extends XyTitleWindow
   {
      
      private var m_write:XyTextButton;
      
      private var m_info:XyTextButton;
      
      private var m_rest:XyTextButton;
      
      private var m_textField:TextField;
      
      private var bgImg:DisplayObject;
      
      private var m_mask:Sprite;
      
      private var m_hasWrite:Boolean;
      
      private var m_isLock:Boolean;
      
      private var m_registerOnLockPanel:PanelRegisterOnLock;
      
      private var m_registerSuccessOnLockPanel:PanelRegisterSuccessOnLock;
      
      private var buffLimit:BuffLimitNewGuideAll;
      
      private var timer:Timer;
      
      private var m_reLogin:Boolean = false;
      
      private var m_restTimer:Timer;
      
      public function PanelLockScreen()
      {
         super();
         this.layer = 10;
         this.hasMask = true;
         init();
      }
      
      private function init() : void
      {
         trace("创建PanelLockScreen！");
         this.title = "防沉迷提醒";
         this.showCloseButton = false;
         this.setToDefaultPosition();
      }
      
      private function setToDefaultPosition() : void
      {
         if(m_hasWrite || this.m_reLogin)
         {
            if(!this.m_reLogin)
            {
               m_textField.text = "您的在线时间累计已经到达三小时，先休息一段时间再进行游戏吧！";
            }
            else
            {
               m_textField.text = "您的离线时间没有达到五小时，先休息一段时间再进行游戏吧。";
               this.title = "防沉迷提醒";
            }
            m_textField.width = 270;
            m_textField.x = 35;
            m_textField.y = 55;
            m_textField.mouseEnabled = false;
            m_textField.textColor = 0;
            m_textField.wordWrap = true;
            m_textField.height = m_textField.textHeight + 4;
            if(bgImg)
            {
               bgImg.width = m_textField.width + 10;
               bgImg.height = m_textField.height + 6;
               bgImg.x = m_textField.x - 5;
               bgImg.y = m_textField.y - 5;
            }
            this.m_write.visible = false;
            this.m_rest.visible = true;
            this.m_rest.x = 100;
            this.m_rest.y = m_textField.y + m_textField.height + 10;
            this.setActualSize(340,m_textField.height + this.m_rest.height + 106);
            m_restTimer = new Timer(1000,0);
            m_restTimer.addEventListener("timer",onRestTimer);
            m_restTimer.start();
            this.m_rest.labelText = "休息一下(30)";
         }
         else
         {
            m_textField.text = "您还没有进行防沉迷认证，系统将把您列入防沉迷范围，现在您的在线时间累计已经到达三小时，先休息一段时间再进行游戏吧！";
            m_textField.width = 270;
            m_textField.x = 35;
            m_textField.y = 55;
            m_textField.mouseEnabled = false;
            m_textField.textColor = 0;
            m_textField.wordWrap = true;
            m_textField.height = m_textField.textHeight + 4;
            if(bgImg)
            {
               bgImg.width = m_textField.width + 10;
               bgImg.height = m_textField.height + 6;
               bgImg.x = m_textField.x - 5;
               bgImg.y = m_textField.y - 5;
            }
            this.m_write.visible = true;
            this.m_write.x = 50;
            this.m_write.y = m_textField.y + m_textField.height + 10;
            this.m_rest.visible = true;
            this.m_rest.x = 190;
            this.m_rest.y = this.m_write.y;
            this.setActualSize(340,m_textField.height + this.m_write.height + 106);
            m_restTimer = new Timer(1000,0);
            m_restTimer.addEventListener("timer",onRestTimer);
            m_restTimer.start();
            this.m_rest.labelText = "休息一下(30)";
         }
         this.move(330,200);
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.closeBtn.visible = false;
         this.m_textField = new TextField();
         this.m_textField.selectable = false;
         this.m_write = new XyTextButton();
         this.m_write.labelText = "进行防沉迷认证";
         this.m_write.setActualSize(120,20);
         this.m_info = new XyTextButton();
         this.m_info.labelText = "详情";
         m_rest = new XyTextButton();
         m_rest.setActualSize(100,20);
         m_rest.labelText = "休息一下";
         this.bgImg = GlobalResource.getDisplayObject(GlobalResource.TEXTAREA);
         this.addChild(m_write);
         this.addChild(m_rest);
         this.m_write.addEventListener("click",onOpenRegisterPanel);
         m_rest.addEventListener("click",onRest);
         if(this.bgImg)
         {
            this.addChild(bgImg);
         }
         this.addChild(m_textField);
      }
      
      public function lockScreen() : void
      {
         this.m_isLock = true;
         this.creatMask();
         lockKey();
         this.show();
      }
      
      public function set reLogin(param1:Boolean) : void
      {
         this.m_reLogin = param1;
      }
      
      private function lockKey() : void
      {
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         if(this.m_isLock)
         {
            timer = new Timer(2000,1);
            timer.start();
            timer.addEventListener("timer",this.nowLockKey);
         }
      }
      
      private function nowLockKey(param1:TimerEvent) : void
      {
         if(timer)
         {
            timer.removeEventListener("timer",this.nowLockKey);
            timer.stop();
            timer = null;
         }
         if(!buffLimit)
         {
            buffLimit = new BuffLimitNewGuideAll(GameData.me);
         }
         BuffControl.getInstance().addClientBuff(buffLimit,GameData.g_id);
      }
      
      private function onOpenRegisterPanel(param1:MouseEvent) : void
      {
         if(this.m_restTimer)
         {
            this.m_restTimer.removeEventListener("timer",onRestTimer);
            this.m_restTimer.stop();
            m_restTimer = null;
         }
         this.m_rest.labelText = "休息一下";
         if(!m_registerOnLockPanel)
         {
            m_registerOnLockPanel = new PanelRegisterOnLock();
         }
         this.m_registerOnLockPanel.resetText();
         this.m_registerOnLockPanel.setToDefaultPosition();
         m_registerOnLockPanel.show();
      }
      
      public function set hasWrite(param1:Boolean) : void
      {
         this.m_hasWrite = param1;
         this.setToDefaultPosition();
      }
      
      private function creatMask() : void
      {
         if(!m_mask)
         {
            m_mask = new Sprite();
            m_mask.graphics.clear();
            m_mask.visible = true;
            m_mask.graphics.beginFill(0);
            m_mask.graphics.drawRect(0,0,1300,1000);
            m_mask.graphics.endFill();
            m_mask.alpha = 0.7;
            Global.g_SceneManager.addChildToScene(m_mask,10);
         }
         else
         {
            Global.g_SceneManager.addChildToScene(m_mask,10);
         }
      }
      
      public function get isLockScreen() : Boolean
      {
         return this.m_isLock;
      }
      
      public function unLockScreen() : void
      {
         this.m_isLock = false;
         BuffControl.getInstance().removeBuff(GameData.g_id,buffLimit.id);
         this.hide();
         this.visible = false;
         if(this.m_mask)
         {
            Global.g_SceneManager.removeChildFromScene(m_mask,10);
         }
         if(this.m_registerOnLockPanel)
         {
            m_registerOnLockPanel.hide();
         }
         if(this.m_registerSuccessOnLockPanel)
         {
            m_registerSuccessOnLockPanel.hide();
         }
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
         if(timer)
         {
            timer.removeEventListener("timer",this.nowLockKey);
            timer.stop();
            timer = null;
         }
         if(m_restTimer)
         {
            this.m_restTimer.removeEventListener("timer",onRestTimer);
            this.m_restTimer.stop();
            m_restTimer = null;
         }
      }
      
      public function registerIsChild() : void
      {
         this.openRegisterSuccessOnLockPanel();
         this.m_registerSuccessOnLockPanel.setPanelTextMode(true);
         this.hasWrite = true;
      }
      
      public function registerFail(param1:String) : void
      {
         this.openRegisterSuccessOnLockPanel();
         this.m_registerSuccessOnLockPanel.setToUnsuccessMode(param1);
      }
      
      private function openRegisterSuccessOnLockPanel() : void
      {
         if(!this.m_registerSuccessOnLockPanel)
         {
            this.m_registerSuccessOnLockPanel = new PanelRegisterSuccessOnLock();
         }
         m_registerSuccessOnLockPanel.show();
      }
      
      private function onRest(param1:MouseEvent) : void
      {
         UILoginControl.getInstance().returnLogin();
      }
      
      private function onRestTimer(param1:TimerEvent) : void
      {
         if(this.m_rest)
         {
            this.m_rest.labelText = "休息一下(" + (30 - (param1.target as Timer).currentCount) + ")";
         }
         if(this.m_restTimer && this.m_restTimer.currentCount >= 30)
         {
            this.m_restTimer.removeEventListener("timer",onRestTimer);
            this.m_restTimer.stop();
            m_restTimer = null;
            this.onRest(null);
         }
      }
      
      override public function get orgParent() : DisplayObjectContainer
      {
         return Global.g_SceneManager.LayerTop;
      }
      
      public function onSwitchMap(param1:GameEvent) : void
      {
         nowLockKey(null);
      }
   }
}

