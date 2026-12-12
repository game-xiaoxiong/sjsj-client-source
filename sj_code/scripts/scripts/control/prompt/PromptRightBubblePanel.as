package control.prompt
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import wx.core.UIComponent;
   
   public class PromptRightBubblePanel extends UIComponent
   {
      
      private var m_backGround:MovieClip;
      
      private var m_textField:TextField;
      
      private var m_timer:Timer;
      
      private var m_callBack:Function;
      
      public function PromptRightBubblePanel()
      {
         super();
         this.initName();
         this.mouseChildren = false;
         this.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function initName() : void
      {
         this.m_backGround = Global.g_ResourcesManager.namespace1::getResForDisObj("SJ_RightBubblePanel_mc") as MovieClip;
         this.m_textField = this.m_backGround["fla_textDescribe"] as TextField;
         this.addChild(this.m_backGround);
         this.x = 840;
         this.y = 450;
      }
      
      public function showPanel(param1:int, param2:String, param3:Function = null) : void
      {
         this.m_callBack = param3;
         if(this.m_callBack != null)
         {
            this.buttonMode = true;
         }
         else
         {
            this.buttonMode = false;
         }
         this.m_textField.htmlText = param2;
         this.removeTimer();
         this.addTimer(param1);
         this.show();
      }
      
      private function removeTimer() : void
      {
         if(Boolean(this.m_timer))
         {
            this.m_timer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.onTimerComplete);
            this.m_timer.stop();
            this.m_timer = null;
         }
      }
      
      private function addTimer(param1:int) : void
      {
         if(!this.m_timer)
         {
            this.m_timer = new Timer(param1,1);
            this.m_timer.addEventListener(TimerEvent.TIMER_COMPLETE,this.onTimerComplete);
            this.m_timer.start();
         }
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         this.hide();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(this.m_callBack != null)
         {
            this.m_callBack();
         }
         this.hide();
      }
      
      override public function hide() : void
      {
         this.removeTimer();
         super.hide();
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
