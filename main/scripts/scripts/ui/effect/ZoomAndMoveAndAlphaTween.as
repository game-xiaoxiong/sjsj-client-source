package ui.effect
{
   import animation.ITween;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class ZoomAndMoveAndAlphaTween extends EventDispatcher implements ITween
   {
      
      private var m_target:DisplayObject;
      
      private var m_currentTime:int;
      
      private var m_moveDuration:int;
      
      private var m_alphaDuration:int;
      
      private var m_zoomDuration:int;
      
      private var m_orgCenterX:Number;
      
      private var m_orgCenterY:Number;
      
      private var m_orgAlpha:Number;
      
      private var m_orgScaleX:Number;
      
      private var m_orgScaleY:Number;
      
      private var m_toCenterX:int;
      
      private var m_toCenterY:int;
      
      private var m_toAlpha:Number;
      
      private var m_toScaleX:Number;
      
      private var m_toScaleY:Number;
      
      private var m_moveComplete:Boolean = true;
      
      private var m_alphaComplete:Boolean = true;
      
      private var m_zoomComplete:Boolean = true;
      
      public function ZoomAndMoveAndAlphaTween()
      {
         super();
      }
      
      public function setDuration(param1:int = 5, param2:int = 5, param3:int = 5) : void
      {
         this.m_moveDuration = param1;
         this.m_alphaDuration = param2;
         this.m_zoomDuration = param3;
      }
      
      public function setTarget(param1:DisplayObject) : void
      {
         this.m_target = param1;
         this.setDuration();
      }
      
      public function setOrgStatus(param1:Number = 0, param2:Number = 0, param3:Number = 1, param4:Number = 0.1, param5:Number = 0.1) : void
      {
         this.m_orgCenterX = param1;
         this.m_orgCenterY = param2;
         this.m_orgAlpha = param3;
         this.m_orgScaleX = param4;
         this.m_orgScaleY = param5;
         if(this.m_target)
         {
            this.m_target.alpha = this.m_orgAlpha;
            this.m_target.scaleX = this.m_orgScaleX;
            this.m_target.scaleY = this.m_orgScaleY;
            this.m_target.x = this.m_orgCenterX - this.m_target.width / 2;
            this.m_target.y = this.m_orgCenterY - this.m_target.height / 2;
         }
      }
      
      public function setToStatus(param1:Number = 0, param2:Number = 0, param3:Number = 1, param4:Number = 1, param5:Number = 1) : void
      {
         this.m_toCenterX = param1;
         this.m_toCenterY = param2;
         this.m_toAlpha = param3;
         this.m_toScaleX = param4;
         this.m_toScaleY = param5;
      }
      
      public function refresh(param1:int) : void
      {
         if(this.complete)
         {
            return;
         }
         this.m_currentTime += param1;
         if(!this.m_alphaComplete)
         {
            if(this.m_currentTime >= this.m_alphaDuration)
            {
               this.m_alphaComplete = true;
               this.m_target.alpha = this.m_toAlpha;
            }
            else
            {
               this.m_target.alpha = this.m_orgAlpha + (this.m_toAlpha - this.m_orgAlpha) / this.m_alphaDuration * this.m_currentTime;
            }
         }
         if(!this.m_zoomComplete)
         {
            if(this.m_currentTime >= this.m_zoomDuration)
            {
               this.m_zoomComplete = true;
               this.m_target.scaleX = this.m_toScaleX;
               this.m_target.scaleY = this.m_toScaleY;
            }
            else
            {
               this.m_target.scaleX = this.m_orgScaleX + (this.m_toScaleX - this.m_orgScaleX) / m_zoomDuration * this.m_currentTime;
               this.m_target.scaleY = this.m_orgScaleY + (this.m_toScaleY - this.m_orgScaleY) / m_zoomDuration * this.m_currentTime;
            }
         }
         if(!this.m_moveComplete)
         {
            if(this.m_currentTime >= this.m_moveDuration)
            {
               this.m_moveComplete = true;
               this.m_target.x = this.m_toCenterX - this.m_target.width / 2;
               this.m_target.y = this.m_toCenterY - this.m_target.height / 2;
            }
            else
            {
               this.m_target.x = this.m_orgCenterX - this.m_target.width / 2 + (this.m_toCenterX - this.m_orgCenterX) / this.m_moveDuration * m_currentTime;
               this.m_target.y = this.m_orgCenterY - this.m_target.height / 2 + (this.m_toCenterY - this.m_orgCenterY) / this.m_moveDuration * m_currentTime;
            }
         }
         if(this.complete)
         {
            this.m_currentTime = 0;
            dispatchEvent(new Event("complete"));
         }
      }
      
      public function setStart(param1:Boolean = true, param2:Boolean = false, param3:Boolean = true) : void
      {
         this.m_moveComplete = !param1;
         this.m_alphaComplete = !param2;
         this.m_zoomComplete = !param3;
      }
      
      public function get complete() : Boolean
      {
         return this.m_moveComplete && this.m_alphaComplete && this.m_zoomComplete;
      }
      
      public function setComplete() : void
      {
         this.m_alphaComplete = true;
         this.m_zoomComplete = true;
         this.m_moveComplete = true;
         if(this.m_target)
         {
            this.m_target.alpha = this.m_toAlpha;
            this.m_target.scaleX = this.m_toScaleX;
            this.m_target.scaleY = this.m_toScaleY;
            this.m_target.x = this.m_toCenterX - this.m_target.width / 2;
            this.m_target.y = this.m_toCenterY - this.m_target.height / 2;
         }
      }
      
      public function destroy() : void
      {
         if(this.m_target)
         {
            this.m_target = null;
         }
      }
   }
}

