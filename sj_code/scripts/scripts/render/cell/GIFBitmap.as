package render.cell
{
   import Loading.LoadingConf;
   import cfg.constCFG;
   import control.load.IProxyMsg;
   import control.load.IResetResource;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class GIFBitmap extends Bitmap implements IResetResource
   {
      
      private var m_frameBitmap:BitmapData;
      
      private var m_bitmapData:BitmapData;
      
      private var m_frameWidth:int = 1;
      
      private var m_frameHeight:int = 1;
      
      private var m_delays:Array;
      
      private var m_rowCount:int = 0;
      
      private var m_colCount:int = 0;
      
      private var m_currTime:int = 0;
      
      private var m_currFrame:int = 0;
      
      private var m_currRepeat:uint = 0;
      
      private var m_repeatCount:uint = 0;
      
      private var m_finished:Boolean = false;
      
      private var m_bitmapDataName:String;
      
      public function GIFBitmap(param1:String, param2:int, param3:int, param4:Array, param5:uint = 0, param6:BitmapData = null, param7:int = 0)
      {
         super();
         this.m_bitmapDataName = param1;
         if(param6 == null)
         {
            this.m_bitmapData = LoadingConf.g_resManager.getResForBitmap(param1,constCFG.PROXY_RESOURCE_MAP_EFFECT,this,null,param7);
         }
         else
         {
            this.m_bitmapData = param6;
         }
         this.m_frameWidth = param2;
         this.m_delays = param4;
         this.m_repeatCount = param5;
         if(Boolean(this.m_bitmapData))
         {
            this.resetBitmapData();
         }
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
      }
      
      private function resetBitmapData() : void
      {
         this.m_frameHeight = this.m_bitmapData.height;
         this.m_rowCount = Math.floor(this.m_bitmapData.height / this.m_frameHeight);
         this.m_colCount = Math.floor(this.m_bitmapData.width / this.m_frameWidth);
         this.m_frameBitmap = new BitmapData(this.m_frameWidth,this.m_frameHeight,true);
         this.m_frameBitmap.copyPixels(this.m_bitmapData,new Rectangle(0,0,this.m_frameWidth,this.m_frameHeight),new Point(0,0),this.m_bitmapData,new Point(0,0));
         bitmapData = this.m_frameBitmap;
      }
      
      public function render(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(!this.m_frameBitmap)
         {
            return;
         }
         if(this.m_finished)
         {
            return;
         }
         var _loc4_:int = this.m_currFrame;
         this.m_currTime += param1;
         while(this.m_currTime > this.m_delays[this.m_currFrame])
         {
            this.m_currTime -= this.m_delays[this.m_currFrame];
            ++this.m_currFrame;
            if(this.m_currFrame >= this.m_delays.length)
            {
               if(this.m_repeatCount != 0)
               {
                  ++this.m_currRepeat;
                  if(this.m_currRepeat >= this.m_repeatCount)
                  {
                     this.m_finished = true;
                     return;
                  }
               }
               this.m_currFrame = 0;
               this.m_currTime = 0;
               break;
            }
         }
         if(_loc4_ != this.m_currFrame && this.m_currFrame < this.m_delays.length)
         {
            _loc2_ = this.m_currFrame % this.m_colCount;
            _loc3_ = Math.floor(this.m_currFrame / this.m_colCount);
            this.m_frameBitmap.copyPixels(this.m_bitmapData,new Rectangle(_loc2_ * this.m_frameWidth,_loc3_ * this.m_frameHeight,this.m_frameWidth,this.m_frameHeight),new Point(0,0),this.m_bitmapData,new Point(_loc2_ * this.m_frameWidth,_loc3_ * this.m_frameHeight));
         }
      }
      
      public function reset() : void
      {
         this.m_currTime = 0;
         this.m_currFrame = 0;
      }
      
      public function clone() : GIFBitmap
      {
         return new GIFBitmap(this.m_bitmapDataName,this.m_frameWidth,this.m_frameHeight,this.m_delays);
      }
      
      public function destory() : void
      {
         if(Boolean(this.m_frameBitmap))
         {
            this.m_frameBitmap.dispose();
         }
         this.m_frameBitmap = null;
         this.m_bitmapData = null;
         this.m_frameWidth = 1;
         this.m_frameWidth = 1;
         this.m_delays = null;
         this.m_rowCount = 0;
         this.m_colCount = 0;
         this.m_currTime = 0;
         this.m_currFrame = 0;
      }
   }
}

