package uiComponent.movieClip
{
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import utils.DisplayTool;
   
   public class UIMovieData
   {
      
      public var mcRes:DisplayObject;
      
      public var rectDraw:Rectangle = null;
      
      public var iTotalFrame:int = 0;
      
      public var iFPS:int = 30;
      
      public var bNeedDraw:Boolean;
      
      public var vectFrames:Vector.<BitmapData>;
      
      public var vectPosition:Vector.<Point>;
      
      public var iWidth:int = 0;
      
      public var iHeight:int = 0;
      
      public var iDrawIval:int = 3;
      
      public var iDrawnFrames:int = 0;
      
      public var iLimitFrame:int = 100;
      
      public var counters:int = 0;
      
      public function UIMovieData(param1:DisplayObject, param2:int = 0, param3:Rectangle = null, param4:int = 30)
      {
         super();
         this.mcRes = param1;
         this.rectDraw = param3;
         this.iTotalFrame = param2;
         this.iFPS = param4;
         this.bNeedDraw = true;
         if(Boolean(this.rectDraw))
         {
            this.iWidth = this.rectDraw.width;
            this.iHeight = this.rectDraw.height;
         }
         else
         {
            this.iWidth = 0;
            this.iHeight = 0;
         }
         if(this.iTotalFrame == 0)
         {
            this.iTotalFrame = this.getFrames(param1);
         }
         if(this.iTotalFrame == 0)
         {
            this.iTotalFrame = 1;
         }
         this.vectFrames = new Vector.<BitmapData>();
         this.vectPosition = new Vector.<Point>();
         this.vectFrames.length = this.iTotalFrame + 1;
         this.vectPosition.length = this.iTotalFrame + 1;
      }
      
      private function getFrames(param1:DisplayObject) : int
      {
         var _loc3_:int = 0;
         var _loc6_:DisplayObject = null;
         var _loc7_:int = 0;
         var _loc10_:Boolean = false;
         var _loc2_:Array = [];
         var _loc4_:MovieClip = param1 as MovieClip;
         var _loc5_:DisplayObjectContainer = param1 as DisplayObjectContainer;
         if(!_loc4_ && !_loc5_)
         {
            return 1;
         }
         if(Boolean(_loc4_) && _loc4_.totalFrames > 1)
         {
            if(_loc4_.totalFrames > this.iLimitFrame)
            {
               return this.iLimitFrame;
            }
            return _loc4_.totalFrames;
         }
         if(Boolean(_loc5_))
         {
            _loc3_ = 0;
            while(_loc3_ < _loc5_.numChildren)
            {
               _loc6_ = _loc5_.getChildAt(_loc3_);
               _loc7_ = this.getFrames(_loc6_);
               if(_loc7_ > 1)
               {
                  _loc2_.push(_loc7_);
               }
               _loc3_++;
            }
         }
         if(_loc2_.length == 0)
         {
            return 1;
         }
         var _loc8_:int = int(_loc2_[0]);
         _loc3_ = 1;
         while(_loc3_ < _loc2_.length)
         {
            _loc7_ = int(_loc2_[_loc3_]);
            if(_loc7_ > this.iLimitFrame)
            {
               throw "帧数太大了，内存占用会太高，调整一下帧数";
            }
            if(_loc8_ < _loc7_)
            {
               _loc8_ = _loc7_;
            }
            _loc3_++;
         }
         var _loc9_:int = _loc8_;
         _loc9_ = _loc8_;
         while(_loc9_ <= this.iLimitFrame)
         {
            _loc10_ = true;
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc7_ = int(_loc2_[_loc3_]);
               if(_loc9_ % _loc7_ != 0)
               {
                  _loc10_ = false;
                  break;
               }
               _loc3_++;
            }
            if(_loc10_)
            {
               return _loc9_;
            }
            _loc9_++;
         }
         return this.iLimitFrame;
      }
      
      public function clearRes() : void
      {
         if(Boolean(this.mcRes))
         {
            DisplayTool.stopMovieClip(this.mcRes);
         }
         this.mcRes = null;
         this.bNeedDraw = false;
      }
      
      public function dispose() : void
      {
         var _loc1_:BitmapData = null;
         this.clearRes();
         this.rectDraw = null;
         this.iTotalFrame = 0;
         this.iFPS = 24;
         this.mcRes = null;
         this.bNeedDraw = false;
         for each(_loc1_ in this.vectFrames)
         {
            _loc1_.dispose();
         }
         _loc1_ = null;
         this.vectFrames.length = 0;
         this.vectPosition.length = 0;
         this.iWidth = 0;
         this.iHeight = 0;
         this.iDrawIval = 2;
         this.iDrawnFrames = 0;
         this.iLimitFrame = 100;
      }
   }
}

