package ui.profile
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.events.Event;
   import ui.base.FProgressBar;
   import utils.DateManage;
   
   public class ShieldProgressBar extends FProgressBar implements ITween
   {
      
      private static var m_glowFilters:Array;
      
      private var m_tweenMask:Shape;
      
      private var m_flankHP:int;
      
      private var m_flankStep:int;
      
      private var m_nowHP:int;
      
      private var m_faceStep:int;
      
      private var m_frameNum:int;
      
      private var m_completed:Boolean = true;
      
      private var m_tweenShield:MovieClip;
      
      private var m_mcEffect:MovieClip;
      
      private var m_currValue:int = 0;
      
      private var m_hideTime:int;
      
      private var m_maxValue:int = 0;
      
      private var m_barFrame:int = 1;
      
      private var m_effectFrame:int = 1;
      
      private var m_timerCount:int = 0;
      
      public function ShieldProgressBar()
      {
         super();
      }
      
      override public function set maxValue(param1:int) : void
      {
         super.maxValue = param1;
      }
      
      private function setTweenMask(param1:Number) : void
      {
         this.m_tweenMask.scaleX = param1;
      }
      
      public function update(param1:int, param2:int, param3:int, param4:Number) : void
      {
         this.m_maxValue = param1;
         this.m_currValue = param2;
         this.m_hideTime = param3;
         var _loc5_:Number = param1 / param4;
         if(_loc5_ > 1)
         {
            _loc5_ = 1;
         }
         this.setTweenMask(this.m_currValue / this.m_maxValue * _loc5_);
      }
      
      private function initTweenMask() : void
      {
         if(this.m_tweenShield == null)
         {
            return;
         }
         var _loc1_:Number = this.m_tweenShield.width;
         var _loc2_:Number = this.m_tweenShield.height;
         if(this.m_tweenMask)
         {
            this.m_tweenMask.graphics.clear();
         }
         else
         {
            this.m_tweenMask = new Shape();
         }
         if(this.m_tweenMask.parent)
         {
            removeChild(this.m_tweenMask);
         }
         this.m_tweenMask.graphics.beginFill(16777215);
         this.m_tweenMask.graphics.drawRect(0,0,_loc1_,_loc2_);
         this.m_tweenMask.graphics.endFill();
         addChild(this.m_tweenMask);
         this.m_tweenShield.mask = this.m_tweenMask;
         setTweenMask(0);
      }
      
      public function setBar(param1:MovieClip) : void
      {
         this.m_tweenShield = param1["fla_mcShieldBar"];
         this.m_mcEffect = param1["fla_mcEffect"];
         this.m_mcEffect.visible = false;
         this.m_mcEffect.stop();
         this.addChild(param1);
         this.initTweenMask();
         this.m_tweenMask.x = this.m_tweenShield.x;
         this.m_tweenMask.y = this.m_tweenShield.y;
      }
      
      public function get complete() : Boolean
      {
         return this.m_completed;
      }
      
      private function setComplete() : void
      {
         this.m_completed = true;
         this.m_flankHP = this.m_nowHP;
         this.nowValue = this.m_nowHP;
         TweenControl.getInstance().removeTween(this);
         dispatchEvent(new Event("complete"));
      }
      
      public function hide() : void
      {
         if(this.m_tweenShield && this.m_tweenShield.visible)
         {
            this.m_currValue = 0;
            this.m_tweenShield.stop();
            this.m_tweenShield.visible = false;
            if(this.m_mcEffect)
            {
               this.m_mcEffect.visible = false;
            }
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         if(this.m_currValue > 0)
         {
            if(this.m_tweenShield)
            {
               this.m_tweenShield.visible = true;
               this.m_tweenShield.gotoAndPlay(m_barFrame);
               m_barFrame = m_barFrame + 1;
               if(m_barFrame > this.m_tweenShield.totalFrames)
               {
                  m_barFrame = 1;
               }
               m_timerCount += 33;
               if(m_timerCount >= 1000)
               {
                  m_timerCount = 0;
                  _loc2_ = DateManage.getInstance().getTime().time / 1000;
                  if(_loc2_ - this.m_hideTime >= 0)
                  {
                     this.hide();
                  }
               }
               if(this.m_mcEffect.visible)
               {
                  this.m_mcEffect.gotoAndPlay(this.m_effectFrame);
                  this.m_effectFrame++;
                  if(this.m_effectFrame >= this.m_mcEffect.totalFrames)
                  {
                     this.m_effectFrame = 1;
                  }
               }
            }
         }
         else
         {
            this.hide();
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

