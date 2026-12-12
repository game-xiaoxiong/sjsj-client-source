package render.cell
{
   import control.load.IBitmapDataHolder;
   import control.load.IProxyMsg;
   import control.load.IResetResource;
   import control.load.ProxyMsgControl;
   import data.ActionData;
   import event.CellWrapperEvent;
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import utils.ColorTool;
   import utils.ImageProcessUtil;
   
   public class CellGraphicsWrapper extends EventDispatcher implements ICell, IResetResource
   {
      
      private static var _waterEffectColorTransform:ColorTransform;
      
      private static const MAX_TIME:int = 9999;
      
      private static const BREAK_SPEED:Number = 0.5;
      
      protected var m_currentFrame:int = 0;
      
      protected var m_totalFrame:int = 0;
      
      protected var m_drawMatrix:Matrix;
      
      public var m_currentActionData:ActionData;
      
      protected var m_bitmapDataHolder:IBitmapDataHolder;
      
      protected var m_isDispatchComplete:Boolean;
      
      protected var m_graphics:Graphics;
      
      public var m_shadowGraphics:Graphics;
      
      protected var m_currentTime:int;
      
      protected var m_id:int;
      
      protected var m_currentScale:int;
      
      protected var m_height:int;
      
      protected var m_proxyResourceType:int;
      
      protected var m_bitmapData:BitmapData;
      
      protected var m_orgActData:ActionData;
      
      protected var m_isDraw:Boolean;
      
      private var m_isBreakSoul:Boolean = false;
      
      private var m_filterRect:Rectangle;
      
      private var m_filterType:int;
      
      protected var m_bmdWidth:int = 0;
      
      protected var m_bmdHeight:int = 0;
      
      protected var m_isDestroy:Boolean;
      
      protected var m_bitmapX:Number;
      
      protected var m_bitmapY:Number;
      
      protected var m_alpha:Number;
      
      protected var m_soulBodyOffset:Number = 0;
      
      private var m_haloScale:Number = 0;
      
      private var m_isBreaking:Boolean;
      
      private var m_breakTime:int;
      
      private var _tempBitmapData:BitmapData;
      
      private var m_lastEffectBitmapData:BitmapData;
      
      private var m_lastBitmapData:BitmapData;
      
      private var m_offsetY:Number = 0;
      
      public function CellGraphicsWrapper(param1:IBitmapDataHolder, param2:Graphics, param3:int = 1)
      {
         super();
         this.m_proxyResourceType = param3;
         this.m_bitmapDataHolder = param1;
         this.m_graphics = param2;
         this.m_isDestroy = false;
         this.init();
      }
      
      public function set filterType(param1:int) : void
      {
         this.m_filterType = param1;
         if(this.m_filterType > 0)
         {
            if(!this.m_filterRect)
            {
               this.m_filterRect = new Rectangle();
            }
         }
      }
      
      public function get isBreakSoul() : Boolean
      {
         return this.m_isBreakSoul;
      }
      
      public function set isBreakSoul(param1:Boolean) : void
      {
         this.m_isBreakSoul = param1;
      }
      
      public function get soulBodyOffset() : Number
      {
         return this.m_soulBodyOffset;
      }
      
      public function set soulBodyOffset(param1:Number) : void
      {
         this.m_soulBodyOffset = param1;
      }
      
      public function get haloScale() : Number
      {
         return this.m_haloScale;
      }
      
      public function set haloScale(param1:Number) : void
      {
         this.m_haloScale = param1;
      }
      
      public function set offsetY(param1:Number) : void
      {
         this.m_offsetY = param1;
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function set id(param1:int) : void
      {
         this.m_id = param1;
      }
      
      private function init() : void
      {
         this.m_drawMatrix = new Matrix();
      }
      
      public function get data() : ActionData
      {
         return this.m_currentActionData;
      }
      
      public function get bitmapData() : BitmapData
      {
         return this.m_bitmapData;
      }
      
      public function get matrix() : Matrix
      {
         return this.m_drawMatrix;
      }
      
      public function get graphics() : Graphics
      {
         return this.m_shadowGraphics;
      }
      
      public function get currentFrame() : int
      {
         return this.m_currentFrame;
      }
      
      public function get isDraw() : Boolean
      {
         return this.m_isDraw;
      }
      
      public function get totalFrame() : int
      {
         return this.m_totalFrame;
      }
      
      public function get stiff() : Boolean
      {
         if(Boolean(this.m_currentActionData))
         {
            return this.m_currentActionData.m_dStiff - 1 <= this.m_currentFrame;
         }
         return false;
      }
      
      public function get jump() : Boolean
      {
         if(Boolean(this.m_currentActionData) && this.m_currentActionData.dJump != 0)
         {
            return this.m_currentActionData.dJump - 1 <= this.m_currentFrame;
         }
         return false;
      }
      
      public function set alpha(param1:Number) : void
      {
         this.m_alpha = param1;
      }
      
      public function get framePassTime() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(Boolean(this.m_currentActionData) && this.m_currentActionData.m_dStiff - 1 <= this.m_currentFrame)
         {
            _loc1_ = 0;
            _loc2_ = this.m_currentActionData.m_dStiff - 1;
            while(_loc2_ < this.m_currentFrame)
            {
               _loc1_ += int(this.m_currentActionData.m_dIval[_loc2_]);
               _loc2_++;
            }
            return int(_loc1_ + this.m_currentTime);
         }
         return 0;
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         if(this.m_currentActionData == null)
         {
            return;
         }
         this.m_isDraw = true;
         this.resetBitmapData();
         dispatchEvent(new CellWrapperEvent(CellWrapperEvent.BITMAPDATA_LOAD_COMPLETE));
      }
      
      public function resetBitmapData() : void
      {
         if(this.m_currentActionData == null)
         {
            return;
         }
         if(this.m_currentActionData.m_id == this.m_orgActData.m_id)
         {
            this.m_currentActionData = this.m_orgActData;
            this.m_bitmapData = this.m_bitmapDataHolder.getResForBitmap(this.m_currentActionData.m_cName,this.m_proxyResourceType);
            if(Boolean(this.m_bitmapData))
            {
               this.m_bmdHeight = this.m_bitmapData.height;
               this.m_bmdWidth = this.m_bitmapData.width;
            }
         }
      }
      
      public function reset(param1:ActionData, param2:Boolean = false) : void
      {
         this.clear();
         if(param1 == null || this.m_isBreakSoul && this.m_isBreaking == false)
         {
            return;
         }
         if(param1.m_startFrame != -1)
         {
            this.m_currentFrame = param1.m_startFrame;
         }
         this.m_isDispatchComplete = param2;
         this.m_currentActionData = param1;
         this.m_orgActData = param1;
         this.setBitmapData();
         if(this.m_bitmapData == null)
         {
            this.setProxyActionData();
         }
         this.checkFrames();
      }
      
      private function setBitmapData() : void
      {
         if(this.m_currentActionData.m_cName == "avatar_tx_shuihen" || this.m_currentActionData.m_cName == "avatar_tx_idleshuihenfuyun")
         {
         }
         this.m_bitmapData = this.m_bitmapDataHolder.getResForBitmap(this.m_currentActionData.m_cName,this.m_proxyResourceType,this,this.m_orgActData,this.m_orgActData.m_filterColor);
         if(Boolean(this.m_bitmapData))
         {
            this.m_bmdHeight = this.m_bitmapData.height;
            this.m_bmdWidth = this.m_bitmapData.width;
         }
      }
      
      public function setProxyActionData() : void
      {
         var _loc1_:ActionData = ProxyMsgControl.getInstance().getProxyActionData(this.m_proxyResourceType,this.m_currentActionData);
         this.m_currentActionData = _loc1_;
         if(Boolean(this.m_currentActionData))
         {
            this.m_bitmapData = this.m_bitmapDataHolder.getResForBitmap(this.m_currentActionData.m_cName);
            if(Boolean(this.m_bitmapData))
            {
               this.m_bmdHeight = this.m_bitmapData.height;
               this.m_bmdWidth = this.m_bitmapData.width;
            }
         }
      }
      
      public function render(param1:int, param2:int = 1, param3:Boolean = true) : void
      {
         this.m_currentTime += param1;
         if(this.m_currentActionData == null)
         {
            return;
         }
         if(this.m_isDestroy)
         {
            return;
         }
         if(this.m_isBreaking)
         {
            this.m_soulBodyOffset -= 0.2 * param1;
            if(Math.abs(this.m_soulBodyOffset) > 100)
            {
               this.overBreakSoul();
               this.m_soulBodyOffset = 0;
            }
         }
         this.m_currentScale = param2;
         if(param3 || this.m_soulBodyOffset != 0)
         {
            if(this.m_soulBodyOffset != 0)
            {
               this.m_isDraw = true;
            }
            else
            {
               this.m_isDraw = false;
            }
            this.draw();
         }
         this.checkFrames();
      }
      
      private function checkFrames() : void
      {
         while(this.m_currentTime >= int(this.m_currentActionData.m_dIval[this.m_currentFrame]))
         {
            this.m_isDraw = true;
            this.m_currentTime -= int(this.m_currentActionData.m_dIval[this.m_currentFrame]);
            ++this.m_currentFrame;
            if(this.m_currentFrame >= this.m_currentActionData.m_fNum)
            {
               this.m_currentFrame = 0;
               if(this.m_currentActionData.m_startFrame != -1)
               {
                  this.m_currentFrame = this.m_currentActionData.m_startFrame;
               }
               if(this.m_currentActionData.m_rid != this.m_currentActionData.m_id)
               {
                  dispatchEvent(new Event("ActionChange"));
               }
               else if(this.m_currentActionData.m_fNum == 1)
               {
                  this.m_isDraw = false;
               }
               if(this.m_isDispatchComplete)
               {
                  dispatchEvent(new Event(Event.COMPLETE));
               }
               if(Boolean(this.m_currentActionData) && this.m_currentActionData.m_rid == 0)
               {
                  this.m_currentActionData = null;
                  return;
               }
               return;
            }
         }
      }
      
      private function draw(param1:int = 0, param2:int = 0) : void
      {
         var _loc3_:BitmapData = null;
         if(this.m_filterType == 0)
         {
            _loc3_ = this.m_bitmapData;
         }
         else if(Boolean(this.m_bitmapData))
         {
            _loc3_ = this.m_bitmapData.clone();
         }
         if(Boolean(_loc3_))
         {
            if(this.m_filterType > 0)
            {
               this.m_filterRect.width = _loc3_.width;
               this.m_filterRect.height = _loc3_.height;
               switch(this.m_filterType)
               {
                  case 1:
                     _loc3_.applyFilter(_loc3_,this.m_filterRect,new Point(0,0),ColorTool.FILTER_BLACK_COLOR[0]);
               }
               if(this.m_currentActionData.m_isVertical == 1)
               {
                  this.drawVertical(_loc3_,param1);
               }
               else
               {
                  this.drawHorizontal(_loc3_,param1,param2);
               }
            }
            else if(Boolean(this.m_bitmapData))
            {
               if(this.m_currentActionData.m_isVertical == 1)
               {
                  this.drawVertical(this.m_bitmapData,param1);
               }
               else
               {
                  this.drawHorizontal(this.m_bitmapData,param1,param2);
               }
            }
         }
      }
      
      public function drawUp(param1:int = 1, param2:Boolean = true) : void
      {
         if(this.m_currentActionData == null)
         {
            return;
         }
         if(this.m_isDestroy)
         {
            return;
         }
         this.m_currentScale = param1;
         if(param2)
         {
            this.m_isDraw = false;
            this.draw(-1);
         }
      }
      
      public function drawDown(param1:int = 1, param2:Boolean = true, param3:int = 0) : void
      {
         if(this.m_currentActionData == null)
         {
            return;
         }
         if(this.m_isDestroy)
         {
            return;
         }
         this.m_currentScale = param1;
         if(param2)
         {
            this.m_isDraw = false;
            this.draw(1,param3);
         }
      }
      
      protected function drawVertical(param1:BitmapData, param2:int = 0) : void
      {
         this.m_drawMatrix.identity();
         var _loc3_:int = this.m_currentActionData.m_y - this.m_currentActionData.m_height * 0.5;
         var _loc4_:int = this.m_currentActionData.m_x - this.m_bmdWidth * 0.5 + this.m_soulBodyOffset;
         if(this.m_currentActionData.m_isFlip == 1)
         {
            this.m_drawMatrix.createBox(this.m_currentScale * this.m_currentActionData.m_scaleX,1,0,_loc4_,_loc3_ - this.m_currentFrame * this.m_currentActionData.m_height);
         }
         else
         {
            this.m_drawMatrix.createBox(1,1,0,_loc4_,_loc3_ - this.m_currentFrame * this.m_currentActionData.m_height);
         }
         this.m_drawMatrix.ty -= this.m_height;
         this.m_graphics.beginBitmapFill(param1,this.m_drawMatrix);
         this.m_bitmapX = _loc4_;
         this.m_bitmapY = _loc3_ - this.m_currentActionData.m_height - this.m_height;
         var _loc5_:int = this.m_bitmapX;
         var _loc6_:int = this.m_bitmapY;
         var _loc7_:int = this.m_bmdWidth;
         var _loc8_:int = int(this.m_currentActionData.m_height);
         this.m_graphics.drawRect(_loc5_,_loc6_,_loc7_,_loc8_);
         this.m_graphics.endFill();
      }
      
      public function set height(param1:int) : void
      {
         this.m_height = param1;
      }
      
      public function checkHitTest(param1:Point) : Boolean
      {
         if(Boolean(this.m_bitmapData))
         {
            return this.m_bitmapData.hitTest(new Point(this.m_bitmapX,this.m_bitmapY),0.1,param1);
         }
         return false;
      }
      
      public function startBreakSoul() : void
      {
         this.m_isBreaking = true;
         this.m_breakTime = 0;
      }
      
      public function overBreakSoul() : void
      {
         this.m_isBreaking = false;
      }
      
      protected function getEffectBitmapData(param1:BitmapData, param2:int, param3:*) : BitmapData
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         switch(param2)
         {
            case 0:
               return param1;
            case 1:
               if(param1 == this.m_lastBitmapData)
               {
                  return this.m_lastEffectBitmapData;
               }
               this._tempBitmapData = new BitmapData(param1.width,param1.height,true,0);
               if(_waterEffectColorTransform == null)
               {
                  _waterEffectColorTransform = new ColorTransform();
               }
               _waterEffectColorTransform.alphaMultiplier = 0.5;
               _waterEffectColorTransform.redMultiplier = 0.5;
               _waterEffectColorTransform.blueMultiplier = 0.5;
               _waterEffectColorTransform.greenMultiplier = 0.5;
               _waterEffectColorTransform.alphaOffset = 0;
               _waterEffectColorTransform.redOffset = 31;
               _waterEffectColorTransform.greenOffset = 102;
               _waterEffectColorTransform.blueOffset = 153;
               this._tempBitmapData.draw(param1,null,_waterEffectColorTransform);
               this.m_lastEffectBitmapData = this._tempBitmapData;
               this.m_lastBitmapData = param1;
               return this._tempBitmapData;
            case 2:
               _loc4_ = param3;
               _loc5_ = 100;
               this._tempBitmapData = new BitmapData(param1.width,param1.height,true,0);
               if(_waterEffectColorTransform == null)
               {
                  _waterEffectColorTransform = new ColorTransform();
               }
               _waterEffectColorTransform.alphaMultiplier = 1 - Math.abs(_loc4_) / _loc5_ * 1;
               this._tempBitmapData.draw(param1,null,_waterEffectColorTransform);
               this._tempBitmapData.applyFilter(this._tempBitmapData,this._tempBitmapData.rect,new Point(0,0),ImageProcessUtil.getInstance().generateSpecialColorMatrix(ImageProcessUtil.MATRIX_GREY));
               this.m_lastEffectBitmapData = this._tempBitmapData;
               this.m_lastBitmapData = param1;
               return this._tempBitmapData;
            default:
               return param1;
         }
      }
      
      protected function drawHorizontal(param1:BitmapData, param2:int = 0, param3:int = 0) : void
      {
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         this.m_drawMatrix.identity();
         var _loc4_:int = this.m_currentActionData.m_x - this.m_currentActionData.m_width * 0.5 + this.m_soulBodyOffset;
         if(this.m_currentActionData.m_isFlip == 1)
         {
            this.m_drawMatrix.createBox(this.m_currentScale * this.m_currentActionData.m_scaleX,1,0,_loc4_ - this.m_currentFrame * this.m_currentActionData.m_width,this.m_currentActionData.m_y + this.m_offsetY - this.m_bmdHeight);
         }
         else if(this.m_currentActionData.m_scaleX >= 0)
         {
            this.m_drawMatrix.createBox(1,1,0,_loc4_ - this.m_currentFrame * this.m_currentActionData.m_width,this.m_currentActionData.m_y + this.m_offsetY - this.m_bmdHeight);
         }
         else
         {
            this.m_drawMatrix.createBox(-1,1,0,_loc4_ + (this.m_currentFrame + 1) * this.m_currentActionData.m_width,this.m_currentActionData.m_y + this.m_offsetY - this.m_bmdHeight);
         }
         this.m_drawMatrix.ty -= this.m_height;
         if(this.m_soulBodyOffset != 0)
         {
            param3 = 2;
         }
         var _loc5_:BitmapData = this.getEffectBitmapData(param1,param3,this.m_soulBodyOffset);
         if(this.m_offsetY != 0)
         {
            this.m_graphics.beginBitmapFill(_loc5_,this.m_drawMatrix,true,true);
         }
         else
         {
            this.m_graphics.beginBitmapFill(_loc5_,this.m_drawMatrix);
         }
         this.m_bitmapX = _loc4_;
         this.m_bitmapY = this.m_currentActionData.m_y + this.m_offsetY - this.m_bmdHeight - this.m_height;
         var _loc6_:Number = this.m_bitmapX;
         var _loc7_:Number = this.m_bitmapY;
         var _loc8_:Number = Number(this.m_currentActionData.m_width);
         _loc9_ = this.m_bmdHeight;
         switch(param2)
         {
            case -1:
               _loc10_ = _loc9_;
               if(_loc10_ > -_loc7_)
               {
                  _loc10_ = -_loc7_;
               }
               if(_loc10_ > 0)
               {
                  this.m_graphics.drawRect(_loc6_,_loc7_,_loc8_,_loc10_);
               }
               break;
            case 1:
               _loc10_ = _loc9_;
               if(_loc7_ < 0)
               {
                  _loc10_ += _loc7_;
               }
               this.m_graphics.drawRect(_loc6_,0,_loc8_,_loc10_);
               break;
            default:
               this.m_graphics.drawRect(_loc6_,_loc7_,_loc8_,_loc9_);
         }
         this.m_graphics.endFill();
      }
      
      public function clear() : void
      {
         this.m_isDestroy = false;
         this.m_currentActionData = null;
         this.m_orgActData = null;
         this.m_isDraw = false;
         this.m_currentFrame = 0;
         this.m_totalFrame = 0;
         this.m_currentTime = 0;
      }
      
      public function destroy() : void
      {
         this.m_isDestroy = true;
         this.m_isDraw = false;
         this.m_bitmapDataHolder = null;
         this.m_currentActionData = null;
         this.m_orgActData = null;
         this.m_drawMatrix = null;
         this.m_graphics = null;
      }
   }
}

