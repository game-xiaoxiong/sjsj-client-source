package ui.preventIndulge
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class PreventIndulgeClock extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_mcClock:MovieClip;
      
      private var m_mcClockTip:MovieClip;
      
      private var m_mcClockShake:MovieClip;
      
      private var m_textLabel:F_label;
      
      private var m_hideTimer:Timer;
      
      private var m_showTime:Boolean;
      
      private var m_isShake:Boolean;
      
      public function PreventIndulgeClock()
      {
         super();
         initName();
         this.addChild(this.m_content);
         this.buttonMode = true;
         this.mouseChildren = false;
         this.addEventListener("mouseOver",onMouseOver);
         this.addEventListener("mouseOut",onMouseOut);
         this.stop();
         this.hideLabel();
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_PreventIndulge_Clock") as MovieClip;
         m_mcClock = m_content["fla_mcClock"] as MovieClip;
         m_mcClockTip = m_content["fla_mcClockTip"] as MovieClip;
         m_mcClockShake = m_content["fla_mcClockShake"] as MovieClip;
         m_textLabel = new F_label(m_content["fla_mcClockTip"]["fla_textLabel"] as TextField);
      }
      
      public function setLabel(param1:String) : void
      {
         this.m_textLabel.htmlText = param1;
      }
      
      public function showLabel() : void
      {
         this.m_mcClockTip.visible = true;
      }
      
      public function hideLabel() : void
      {
         this.m_mcClockTip.visible = false;
         this.m_showTime = true;
         this.stop();
      }
      
      public function get showTime() : Boolean
      {
         return this.m_showTime;
      }
      
      public function set showTime(param1:Boolean) : void
      {
         this.m_showTime = param1;
      }
      
      public function setTimer(param1:int) : void
      {
         this.m_hideTimer = new Timer(param1 * 1000,1);
         this.m_hideTimer.addEventListener("timerComplete",onTimerHide);
         this.m_hideTimer.start();
      }
      
      public function shake() : void
      {
         this.m_mcClock.visible = false;
         this.m_mcClockShake.visible = true;
         this.m_mcClockShake.play();
         m_isShake = true;
      }
      
      public function stop() : void
      {
         this.m_mcClock.visible = true;
         this.m_mcClockShake.visible = false;
         this.m_mcClockShake.stop();
         m_isShake = false;
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.showLabel();
         if(this.m_hideTimer)
         {
            this.m_hideTimer.stop();
            this.m_hideTimer.removeEventListener("timerComplete",onTimerHide);
            this.m_hideTimer = null;
         }
         this.stop();
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.hideLabel();
      }
      
      private function onTimerHide(param1:TimerEvent) : void
      {
         this.hideLabel();
         if(this.m_hideTimer)
         {
            this.m_hideTimer.stop();
            this.m_hideTimer.removeEventListener("timerComplete",onTimerHide);
            this.m_hideTimer = null;
         }
         this.stop();
      }
   }
}

