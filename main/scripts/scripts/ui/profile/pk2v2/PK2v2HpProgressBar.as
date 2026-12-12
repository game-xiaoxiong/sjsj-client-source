package ui.profile.pk2v2
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.Bitmap;
   import flash.display.Shape;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.GlowFilter;
   import ui.base.FProgressBar;
   
   public class PK2v2HpProgressBar extends FProgressBar implements ITween
   {
      
      private static var m_glowFilters:Array;
      
      private var m_tweenHp:Bitmap;
      
      private var m_tweenMask:Shape;
      
      private var m_flankHP:int;
      
      private var m_flankStep:int;
      
      private var m_nowHP:int;
      
      private var m_faceStep:int;
      
      private var m_frameNum:int;
      
      private var m_completed:Boolean = true;
      
      private var m_isBig:Boolean = true;
      
      public function PK2v2HpProgressBar(param1:Boolean = true)
      {
         super();
         m_isBig = param1;
      }
      
      public static function getGlowFilter(param1:int) : Array
      {
         var _loc3_:int = 0;
         var _loc4_:GlowFilter = null;
         var _loc2_:ColorMatrixFilter = null;
         if(param1 > 5)
         {
            return null;
         }
         if(!m_glowFilters)
         {
            m_glowFilters = [];
            _loc3_ = 0;
            while(_loc3_ <= 5)
            {
               _loc4_ = new GlowFilter(16777215,1,10 - _loc3_ * 2,10 - _loc3_ * 2,2 - 0.4 * _loc3_);
               _loc2_ = new ColorMatrixFilter([1,0,0,0,200 - 40 * _loc3_,0,1,0,0,200 - 40 * _loc3_,0,0,1,0,200 - 40 * _loc3_,0,0,0,1,0]);
               m_glowFilters.push([_loc4_,_loc2_]);
               _loc3_++;
            }
         }
         return m_glowFilters[param1];
      }
      
      public function get currentHp() : int
      {
         return this.m_nowHP;
      }
      
      public function set minusHp(param1:int) : void
      {
         if(this.m_nowHP == param1)
         {
            nowValue = param1;
            return;
         }
         if(param1 > this.m_flankHP)
         {
            this.m_flankHP = param1;
         }
         if(param1 > this.nowValue)
         {
            this.nowValue = param1;
         }
         m_nowHP = param1;
         this.m_flankStep = (this.m_flankHP - this.m_nowHP) / 10;
         this.m_faceStep = (this.nowValue - this.m_nowHP) / 5;
         this.m_frameNum = 0;
         this.m_completed = false;
         TweenControl.getInstance().addTween(this);
      }
      
      public function setNowHp(param1:int) : void
      {
         this.m_nowHP = param1;
         this.m_flankHP = this.m_nowHP;
         this.nowValue = this.m_nowHP;
         this.setTweenHp(this.m_flankHP / this.maxValue);
      }
      
      override public function set maxValue(param1:int) : void
      {
         super.maxValue = param1;
         this.setTweenHp(this.m_flankHP / this.maxValue);
      }
      
      private function setTweenHp(param1:Number) : void
      {
         this.m_tweenMask.scaleX = param1;
      }
      
      private function initTweenMask() : void
      {
         if(this.m_tweenHp == null)
         {
            return;
         }
         var _loc1_:Number = this.m_tweenHp.width;
         var _loc2_:Number = this.m_tweenHp.height;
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
         this.m_tweenHp.mask = this.m_tweenMask;
         setTweenHp(0);
      }
      
      public function setBar(param1:Bitmap, param2:Bitmap = null) : void
      {
         if(!param1 || !param1.bitmapData)
         {
            return;
         }
         if(param2)
         {
            this.m_tweenHp = param2;
         }
         else
         {
            this.m_tweenHp = new Bitmap(param1.bitmapData);
            this.m_tweenHp.alpha = 0.5;
         }
         this.addChild(this.m_tweenHp);
         this.initTweenMask();
         bar = param1;
         this.m_tweenHp.x = this.bar.x;
         this.m_tweenHp.y = this.bar.y;
         this.m_tweenMask.x = this.m_tweenHp.x;
         this.m_tweenMask.y = this.m_tweenHp.y;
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
      }
      
      public function refresh(param1:int) : void
      {
         if(!this.bar)
         {
            return;
         }
         if(this.m_completed == true)
         {
            return;
         }
         if(this.m_frameNum < 5)
         {
            if(this.nowValue < this.m_nowHP || this.m_faceStep < 0)
            {
               this.nowValue = this.m_nowHP;
            }
            else if(this.nowValue > this.m_nowHP && this.m_faceStep > 0)
            {
               this.nowValue -= this.m_faceStep;
            }
            if(this.m_frameNum == 4)
            {
               this.nowValue = this.m_nowHP;
            }
            this.bar.filters = PK2v2HpProgressBar.getGlowFilter(this.m_frameNum);
         }
         else if(this.m_frameNum < 15)
         {
            if(this.m_frameNum == 5)
            {
               this.bar.filters = PK2v2HpProgressBar.getGlowFilter(this.m_frameNum);
            }
            this.m_flankHP -= this.m_flankStep;
            if(this.m_flankHP < this.nowValue)
            {
               this.setComplete();
               this.m_frameNum = 15;
            }
         }
         else
         {
            this.setComplete();
         }
         this.setTweenHp(this.m_flankHP / this.maxValue);
         this.m_frameNum++;
      }
      
      public function destroy() : void
      {
      }
   }
}

