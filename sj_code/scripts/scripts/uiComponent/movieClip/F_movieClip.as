package uiComponent.movieClip
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.MovieClip;
   import uiComponent.F_displayPlugin;
   
   public class F_movieClip extends F_displayPlugin implements ITween
   {
      
      protected var m_nowFrame:int;
      
      protected var m_rate:int = 29;
      
      protected var m_frameTime:Number = 34.48275862068966;
      
      protected var m_isPlay:Boolean;
      
      protected var m_frameScriptArr:Array;
      
      protected var m_timeCount:Number;
      
      protected var m_totalFrames:int;
      
      public function F_movieClip(param1:MovieClip)
      {
         super(param1);
         this.m_totalFrames = param1.totalFrames;
         param1.gotoAndStop(1);
         this.m_nowFrame = 1;
         this.m_frameScriptArr = [];
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Function = null;
         if(this.m_rate <= 0)
         {
            return;
         }
         if(this.m_isPlay)
         {
            _loc2_ = this.m_nowFrame;
            this.m_timeCount += param1;
            while(this.m_timeCount > this.m_frameTime)
            {
               this.m_timeCount -= this.m_frameTime;
               this.m_nowFrame = this.m_nowFrame % this.m_totalFrames + 1;
               if(Boolean(this.m_frameScriptArr[this.m_nowFrame]))
               {
                  _loc3_ = this.m_frameScriptArr[this.m_nowFrame] as Function;
                  _loc3_();
               }
            }
            if(_loc2_ != this.m_nowFrame)
            {
               (this.m_displayObject as MovieClip).gotoAndStop(this.m_nowFrame);
            }
         }
         else
         {
            TweenControl.getInstance().removeTween(this);
         }
      }
      
      public function gotoAndPlay(param1:int) : void
      {
         (this.m_displayObject as MovieClip).gotoAndStop(param1);
         TweenControl.getInstance().addTween(this);
         this.m_isPlay = true;
         this.m_timeCount = 0;
      }
      
      public function gotoAndStop(param1:int) : void
      {
         (this.m_displayObject as MovieClip).gotoAndStop(param1);
         TweenControl.getInstance().removeTween(this);
         this.m_isPlay = false;
         this.m_timeCount = 0;
      }
      
      public function play() : void
      {
         TweenControl.getInstance().addTween(this);
         this.m_isPlay = true;
         this.m_timeCount = 0;
      }
      
      public function stop() : void
      {
         TweenControl.getInstance().removeTween(this);
         this.m_isPlay = false;
         this.m_timeCount = 0;
      }
      
      public function get totalFrames() : int
      {
         return this.m_totalFrames;
      }
      
      public function set rate(param1:int) : void
      {
         this.m_rate = param1;
         this.m_frameTime = 1000 / this.m_rate;
      }
      
      public function addFrameScript(param1:int, param2:Function) : void
      {
         this.m_frameScriptArr[param1] = param2;
      }
   }
}

