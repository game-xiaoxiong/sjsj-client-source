package func.orbment
{
   import animation.ITween;
   import control.TweenControl;
   import flash.events.EventDispatcher;
   
   public class OrbmentAnimationTween extends EventDispatcher implements ITween
   {
      
      public static const ANIMATION_SYNTH:int = 0;
      
      public static const ANIMATION_SET_ITEM:int = 1;
      
      public static const TIME_ARR:Array = [1000,1000];
      
      public static const MAX_TIME_ARR:Array = [3000,3000];
      
      private var m_animationCount:int = -1;
      
      private var m_animationType:int;
      
      public function OrbmentAnimationTween()
      {
         super();
      }
      
      public function start(param1:int) : void
      {
         m_animationType = param1;
         this.m_animationCount = 0;
         TweenControl.getInstance().addTween(this);
      }
      
      public function stop() : void
      {
         this.m_animationCount = -1;
         TweenControl.getInstance().removeTween(this);
      }
      
      public function get animationCount() : int
      {
         return this.m_animationCount;
      }
      
      public function get isInAnimation() : Boolean
      {
         return this.m_animationCount != -1;
      }
      
      public function get animationType() : int
      {
         return this.m_animationType;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         this.m_animationCount += param1;
         switch(this.m_animationType)
         {
            case 0:
               if(OrbmentModule.getInstance().panelData.nowSynthId != 0)
               {
                  if(this.m_animationCount > MAX_TIME_ARR[this.m_animationType])
                  {
                     OrbmentModule.getInstance().panelData.nowSynthId = 0;
                     this.stop();
                  }
               }
               else if(this.m_animationCount > TIME_ARR[this.m_animationType])
               {
                  this.stop();
               }
               break;
            case 1:
               if(OrbmentModule.getInstance().panelData.isSetItem)
               {
                  if(this.m_animationCount > MAX_TIME_ARR[this.m_animationType])
                  {
                     OrbmentModule.getInstance().panelData.isSetItem = false;
                     this.stop();
                  }
               }
               else if(this.m_animationCount > TIME_ARR[this.m_animationType])
               {
                  this.stop();
               }
               break;
            default:
               this.stop();
         }
         OrbmentModule.getInstance().refresh(4);
      }
      
      public function destroy() : void
      {
      }
   }
}

