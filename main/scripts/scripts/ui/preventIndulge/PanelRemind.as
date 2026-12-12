package ui.preventIndulge
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import ui.base.XyTextButton;
   import ui.base.XyTitleWindow;
   
   public class PanelRemind extends XyTitleWindow
   {
      
      private var m_write:XyTextButton;
      
      private var m_cancel:XyTextButton;
      
      private var m_textField:TextField;
      
      private var bgImg:DisplayObject;
      
      private var hasWrite:Boolean;
      
      private var m_timer:Timer;
      
      private var m_remindMode:int;
      
      public function PanelRemind()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         this.title = "防沉迷提醒";
         this.setToDefaultPosition();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_textField = new TextField();
         m_textField.text = "default text!";
         m_textField.width = 240;
         m_textField.textColor = 0;
         m_textField.wordWrap = true;
         bgImg = GlobalResource.getDisplayObject(GlobalResource.TEXTAREA);
         m_write = new XyTextButton();
         m_write.labelText = "立即填写";
         m_write.setActualSize(60,20);
         m_cancel = new XyTextButton();
         m_cancel.labelText = "我知道了";
         m_cancel.setActualSize(60,20);
         resetPanelPosition();
         this.addChild(bgImg);
         this.addChild(m_textField);
         this.addChild(m_write);
         this.addChild(m_cancel);
         m_cancel.addEventListener("click",this.onClose);
         m_write.addEventListener("click",this.onOpenRegisterPanel);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
      }
      
      public function setToDefaultPosition() : void
      {
         if(this.m_remindMode != 3)
         {
            this.x = 1000 - this.width;
            this.y = 520 - this.height;
         }
         else
         {
            this.x = 450;
            this.y = 200;
         }
      }
      
      public function autoSize() : void
      {
         this.setActualSize(300,this.bgImg.height + m_write.height + 100);
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         PreventIndulgeControl.getInstance().closeRemindPanel();
      }
      
      private function onOpenRegisterPanel(param1:MouseEvent) : void
      {
         PreventIndulgeControl.getInstance().closeRemindPanel();
         PreventIndulgeControl.getInstance().openRegisterPanel();
      }
      
      public function set remindText(param1:String) : void
      {
         m_textField.text = param1;
         resetPanelPosition();
         autoSize();
      }
      
      private function resetPanelPosition() : void
      {
         m_textField.x = 35;
         m_textField.y = 55;
         m_textField.height = m_textField.textHeight + 4;
         if(bgImg)
         {
            bgImg.width = m_textField.width + 10;
            bgImg.height = m_textField.textHeight + 10;
            bgImg.x = m_textField.x - 5;
            bgImg.y = m_textField.y - 5;
         }
         if(hasWrite)
         {
            this.m_cancel.move(120,bgImg.y + bgImg.height + 17);
            this.m_write.visible = false;
         }
         else
         {
            m_write.move(72,bgImg.y + bgImg.height + 17);
            m_cancel.move(160,m_write.y);
         }
      }
      
      public function resetTimer(param1:uint) : void
      {
         if(param1 == 0)
         {
            return;
         }
         m_timer = new Timer(param1 * 1000,1);
         m_timer.start();
         m_timer.addEventListener("timerComplete",this.timeOver);
      }
      
      private function timeOver(param1:TimerEvent) : void
      {
         PreventIndulgeControl.getInstance().closeRemindPanel();
         m_timer.stop();
         m_timer.removeEventListener("timerComplete",this.timeOver);
      }
      
      public function set hasRegister(param1:Boolean) : void
      {
         this.hasWrite = param1;
      }
      
      public function set remindMode(param1:uint) : void
      {
         m_remindMode = param1;
         switch(int(param1) - 1)
         {
            case 0:
               if(this.hasWrite)
               {
                  this.remindText = "您累计游戏时间已满1小时，注意休息哦!";
                  this.resetTimer(3);
               }
               else
               {
                  this.remindText = "您还未填写身份认证信息，账号已被纳入防沉迷系统。您累计游戏时间已满1小时，请注意休息!";
                  this.resetTimer(30);
               }
               break;
            case 1:
               if(this.hasWrite)
               {
                  this.remindText = "您累计游戏时间已满2小时，注意休息哦!";
                  this.resetTimer(3);
               }
               else
               {
                  this.remindText = "您还未填写身份认证信息，账号已被纳入防沉迷系统。您累计游戏时间已满2小时，请注意休息!";
                  this.resetTimer(30);
               }
               break;
            case 2:
               if(this.hasWrite)
               {
                  this.remindText = "您的账户防沉迷剩余时间还有5分钟，系统会在您防沉迷剩余时间结束时自动将您离线一段时间进行休息。";
                  this.resetTimer(30);
               }
               else
               {
                  this.remindText = "您还未填写身份认证信息，账号已被纳入防沉迷范围。现在防沉迷剩余时间还有5分钟，系统会在您防沉迷剩余时间结束时自动将您离线一段时间进行休息。";
                  this.resetTimer(30);
               }
         }
      }
   }
}

