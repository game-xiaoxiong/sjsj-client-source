package ui.sceneMovie
{
   import animation.ITween;
   import control.TweenControl;
   import flash.events.EventDispatcher;
   import ui.sceneMovie.base.IPassMovie;
   
   public class PassAnimationContorl extends EventDispatcher implements ITween
   {
      
      private static var m_instance:PassAnimationContorl;
      
      private var m_appear:int = 0;
      
      private var m_pause:int = 2000;
      
      private var m_clear:int = 500;
      
      private var m_currentTime:int;
      
      private var m_animation:IPassMovie;
      
      public function PassAnimationContorl()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : PassAnimationContorl
      {
         if(!m_instance)
         {
            m_instance = new PassAnimationContorl();
         }
         return m_instance;
      }
      
      public function play(param1:IPassMovie, param2:int = 0, param3:int = 2000, param4:int = 500) : void
      {
         this.m_currentTime = 0;
         this.m_animation = param1;
         this.m_appear = param2;
         this.m_pause = param3;
         this.m_clear = param4;
         TweenControl.getInstance().addTween(this);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         this.m_currentTime += param1;
         if(this.m_currentTime > this.m_appear + this.m_pause)
         {
            if(this.m_clear > 0 && this.m_currentTime <= this.m_appear + this.m_pause + this.m_clear)
            {
               this.m_animation.clear((this.m_currentTime - this.m_appear - this.m_pause) / this.m_clear);
            }
            else
            {
               this.m_animation.clear(1);
               this.onCompleted();
            }
         }
         else if(this.m_currentTime > this.m_appear)
         {
            if(this.m_pause > 0 && this.m_currentTime <= this.m_appear + this.m_pause)
            {
               if(this.m_animation.pause((this.m_currentTime - this.m_appear) / this.m_pause))
               {
                  if(this.m_currentTime < this.m_appear + this.m_pause)
                  {
                     this.m_currentTime = this.m_appear + this.m_pause;
                  }
               }
            }
            else
            {
               this.m_animation.pause(1);
            }
         }
         else if(this.m_appear > 0 && this.m_currentTime < this.m_appear)
         {
            this.m_animation.appear(this.m_currentTime / this.m_clear);
         }
         else
         {
            this.m_animation.appear(1);
         }
      }
      
      public function onCompleted() : void
      {
         this.m_currentTime = 0;
         this.m_animation = null;
         TweenControl.getInstance().removeTween(this);
      }
      
      public function destroy() : void
      {
      }
   }
}

