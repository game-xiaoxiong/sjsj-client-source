package uiComponent.movieClip
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class UIMovieProxy extends Bitmap implements ITween
   {
      
      private var m_mcRes:DisplayObject;
      
      private var m_vectFrame:Vector.<BitmapData>;
      
      private var m_vectPosition:Vector.<Point>;
      
      private var m_currFrame:int;
      
      private var m_totalFrame:int;
      
      private var m_kData:UIMovieData;
      
      private var m_bNeedDraw:Boolean;
      
      private var m_iDrawnFrames:int = 0;
      
      private var m_iDrawnIval:int = 0;
      
      private var m_currBitmapdata:BitmapData;
      
      private var m_bPlaying:Boolean;
      
      private var m_frameTimer:Number;
      
      public function UIMovieProxy(param1:UIMovieData)
      {
         super();
         this.m_kData = param1;
         this.m_vectFrame = this.m_kData.vectFrames;
         this.m_vectPosition = this.m_kData.vectPosition;
         this.m_mcRes = this.m_kData.mcRes;
         this.m_totalFrame = param1.iTotalFrame;
         this.m_iDrawnFrames = param1.iDrawnFrames;
         this.m_iDrawnIval = param1.iDrawIval;
         this.m_bNeedDraw = param1.bNeedDraw;
         this.m_kData.counters += 1;
         this.m_currFrame = 0;
         this.m_frameTimer = 1 / this.m_kData.iFPS;
         this.m_bPlaying = true;
         if(this.m_bNeedDraw)
         {
            this.drawToBitmap();
         }
         this.frame = 1;
         TweenControl.getInstance().addTween(this);
      }
      
      public function play() : void
      {
         this.m_bPlaying = true;
         if(this.m_currFrame == 0)
         {
            this.frame = 1;
         }
      }
      
      public function stop() : void
      {
         this.m_bPlaying = false;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1)
         {
            this.play();
         }
         else
         {
            this.stop();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:Number = param1 / 1000;
         if(this.m_bNeedDraw)
         {
            this.drawToBitmap();
         }
         if(!this.m_bPlaying)
         {
            return;
         }
         this.m_frameTimer -= _loc2_;
         while(this.m_frameTimer < 0)
         {
            if(this.m_currFrame < this.m_totalFrame)
            {
               this.frame = this.m_currFrame + 1;
            }
            else
            {
               this.frame = 1;
            }
            this.m_frameTimer += 1 / this.m_kData.iFPS;
            if(this.m_iDrawnFrames <= this.m_currFrame)
            {
               break;
            }
         }
      }
      
      protected function drawToBitmap() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Matrix = null;
         var _loc4_:Rectangle = null;
         ++this.m_iDrawnFrames;
         if(this.m_iDrawnFrames > this.m_kData.iLimitFrame)
         {
            this.m_kData.clearRes();
            this.m_mcRes = null;
            this.m_bNeedDraw = false;
            return;
         }
         if(this.m_iDrawnFrames > this.m_totalFrame)
         {
            return;
         }
         if(this.m_kData.iDrawnFrames >= this.m_iDrawnFrames)
         {
            return;
         }
         if((this.m_iDrawnFrames - 1) % this.m_iDrawnIval != 0)
         {
            this.m_currBitmapdata = this.m_vectFrame[this.m_iDrawnFrames - 1];
            this.m_vectFrame[this.m_iDrawnFrames] = this.m_currBitmapdata;
            this.m_vectPosition[this.m_iDrawnFrames] = this.m_vectPosition[this.m_iDrawnFrames - 1];
            return;
         }
         if(!this.m_vectFrame[this.m_iDrawnFrames])
         {
            _loc3_ = this.m_mcRes.transform.matrix;
            _loc4_ = Boolean(this.m_kData.rectDraw) ? this.m_kData.rectDraw : this.m_mcRes.getBounds(this.m_mcRes);
            _loc1_ = Math.max(1,_loc4_.width);
            _loc2_ = Math.max(1,_loc4_.height);
            this.m_vectPosition[this.m_iDrawnFrames] = new Point(int(_loc4_.x + _loc3_.tx),int(_loc4_.y + _loc3_.ty));
            _loc3_.tx = -int(_loc4_.x);
            _loc3_.ty = -int(_loc4_.y);
            this.m_currBitmapdata = new BitmapData(_loc1_,_loc2_,true,0);
            this.m_currBitmapdata.draw(this.m_mcRes,_loc3_,null,null,null,false);
            this.m_vectFrame[this.m_iDrawnFrames] = this.m_currBitmapdata;
            this.m_kData.iDrawnFrames = this.m_iDrawnFrames;
         }
      }
      
      public function set frame(param1:int) : void
      {
         this.m_currFrame = param1;
         this.m_currBitmapdata = this.m_vectFrame[this.m_currFrame];
         if(this.m_currBitmapdata == bitmapData)
         {
            return;
         }
         bitmapData = this.m_vectFrame[this.m_currFrame];
         x = this.m_vectPosition[this.m_currFrame].x;
         y = this.m_vectPosition[this.m_currFrame].y;
      }
      
      public function destroy() : void
      {
         this.m_mcRes = null;
         this.m_vectFrame = null;
         this.m_vectPosition = null;
         this.m_currBitmapdata = null;
         TweenControl.getInstance().removeTween(this);
         if(Boolean(this.m_kData))
         {
            this.m_kData.counters -= 1;
            if(this.m_kData.counters <= 0)
            {
               this.m_kData.dispose();
            }
            this.m_kData = null;
         }
      }
   }
}

