package uiComponent.tip
{
   import animation.ITween;
   import control.TweenControl;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class F_txtTimer extends EventDispatcher implements ITween
   {
      
      private var m_txtTimer:F_label;
      
      private var m_dstTime:int;
      
      private var m_extraDescribe:String;
      
      private var m_stopDescribe:String;
      
      public function F_txtTimer(param1:TextField)
      {
         super();
         this.m_txtTimer = new F_label(param1);
         this.m_txtTimer.visible = false;
         this.m_extraDescribe = "";
      }
      
      public function set extraDescribe(param1:String) : void
      {
         this.m_extraDescribe = param1;
      }
      
      public function set stopDescribe(param1:String) : void
      {
         this.m_stopDescribe = param1;
         this.m_txtTimer.visible = true;
         this.m_txtTimer.text = this.m_stopDescribe;
      }
      
      public function start(param1:int) : void
      {
         this.m_dstTime = param1;
         this.m_txtTimer.visible = true;
         TweenControl.getInstance().addTween(this);
      }
      
      public function stop() : void
      {
         if(Boolean(this.m_stopDescribe))
         {
            this.m_txtTimer.text = this.m_stopDescribe;
         }
         else
         {
            this.m_txtTimer.visible = false;
         }
         TweenControl.getInstance().removeTween(this);
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc2_ >= this.m_dstTime)
         {
            this.stop();
            this.dispatchEvent(new Event(Event.COMPLETE));
         }
         else
         {
            this.m_txtTimer.text = this.m_extraDescribe + DateManage.getInstance().getChangeTimeFormat(this.m_dstTime - _loc2_);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

