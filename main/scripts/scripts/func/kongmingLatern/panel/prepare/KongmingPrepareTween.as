package func.kongmingLatern.panel.prepare
{
   import animation.ITween;
   import control.TweenControl;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class KongmingPrepareTween extends EventDispatcher implements ITween
   {
      
      private var m_txtTime:F_label;
      
      private var m_dstTime:int;
      
      private var m_addTween:Boolean;
      
      public function KongmingPrepareTween(param1:TextField)
      {
         super();
         m_txtTime = new F_label(param1);
         m_txtTime.visible = false;
      }
      
      public function start(param1:int) : void
      {
         m_dstTime = param1;
         m_txtTime.visible = true;
         if(!this.m_addTween)
         {
            this.m_addTween = true;
            TweenControl.getInstance().addTween(this);
         }
      }
      
      public function stop() : void
      {
         m_txtTime.visible = false;
         this.m_addTween = false;
         TweenControl.getInstance().removeTween(this);
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc2_ >= m_dstTime)
         {
            this.stop();
            this.dispatchEvent(new Event("complete"));
         }
         else
         {
            m_txtTime.text = "离许愿时间：" + DateManage.getInstance().getChangeTimeFormat(m_dstTime - _loc2_);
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

