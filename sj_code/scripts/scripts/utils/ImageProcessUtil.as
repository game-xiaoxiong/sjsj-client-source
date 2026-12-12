package utils
{
   import flash.display.DisplayObject;
   import flash.filters.BlurFilter;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.ConvolutionFilter;
   import flash.filters.DropShadowFilter;
   import flash.filters.GlowFilter;
   
   public class ImageProcessUtil
   {
      
      private static var g_instance:ImageProcessUtil;
      
      public static const MATRIX_BRIGHTNESS:int = 1;
      
      public static const MATRIX_GREY:int = 2;
      
      public static const MATRIX_CONTRAST:int = 3;
      
      public static const MATRIX_SATURATION:int = 4;
      
      public static const MATRIX_REVERSE:int = 5;
      
      public static const MATRIX_NORMAL:int = 6;
      
      public static const MATRIX_BINARIZATION:int = 7;
      
      public static const MATRIX_HUE:int = 8;
      
      public static const Laplacian:Array = [0,-1,0,-1,4,-1,0,-1,0];
      
      public static const Laplacian_ex:Array = [-1,-1,-1,-1,8,-1,-1,-1,-1];
      
      public static const Relief:Array = [-2,-2,0,-2,1,2,0,2,2];
      
      public static const fuzzy:Array = [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1];
      
      private var m_rangeMax:Number = 0;
      
      private var m_rangeMin:Number = 0;
      
      private var m_curFuncCallback:Function;
      
      public function ImageProcessUtil()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : ImageProcessUtil
      {
         if(!g_instance)
         {
            g_instance = new ImageProcessUtil();
         }
         return g_instance;
      }
      
      public function get rangeMin() : Number
      {
         return this.m_rangeMin;
      }
      
      public function get rangeMax() : Number
      {
         return this.m_rangeMax;
      }
      
      public function get curFuncCallback() : Function
      {
         return this.m_curFuncCallback;
      }
      
      public function set curFuncCallback(param1:Function) : void
      {
         this.m_curFuncCallback = param1;
      }
      
      public function setFuncRange(param1:Number, param2:Number) : void
      {
         this.m_rangeMax = param1;
         this.m_rangeMin = param2;
      }
      
      public function glow(param1:DisplayObject) : void
      {
         var _loc2_:GlowFilter = new GlowFilter(16776960);
         param1.filters = [_loc2_];
      }
      
      public function blur(param1:DisplayObject) : void
      {
         var _loc2_:BlurFilter = new BlurFilter();
         param1.filters = [_loc2_];
      }
      
      public function dropShadow(param1:DisplayObject) : void
      {
         var _loc2_:DropShadowFilter = new DropShadowFilter();
         param1.filters = [_loc2_];
      }
      
      public function generateToneColorMatrix(param1:uint, param2:Number) : ColorMatrixFilter
      {
         var _loc3_:Array = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         _loc4_ = _loc5_ = _loc6_ = 1 - param2;
         var _loc7_:uint = uint(param1 >> 16 & 0xFF);
         var _loc8_:uint = uint(param1 >> 8 & 0xFF);
         var _loc9_:uint = uint(param1 & 0xFF);
         var _loc10_:Number = Math.round(_loc7_ * param2);
         var _loc11_:Number = Math.round(_loc8_ * param2);
         var _loc12_:Number = Math.round(_loc9_ * param2);
         _loc3_ = [_loc4_,0,0,0,_loc10_,0,_loc5_,0,0,_loc11_,0,0,_loc6_,0,_loc12_,0,0,0,1,0];
         return new ColorMatrixFilter(_loc3_);
      }
      
      public function generateHueColorMatrix(param1:Number) : ColorMatrixFilter
      {
         var _loc2_:Number = Math.cos(param1 * Math.PI / 180);
         var _loc3_:Number = Math.sin(param1 * Math.PI / 180);
         var _loc4_:Number = 0.213;
         var _loc5_:Number = 0.715;
         var _loc6_:Number = 0.072;
         return new ColorMatrixFilter([_loc4_ + _loc2_ * (1 - _loc4_) + _loc3_ * (0 - _loc4_),_loc5_ + _loc2_ * (0 - _loc5_) + _loc3_ * (0 - _loc5_),_loc6_ + _loc2_ * (0 - _loc6_) + _loc3_ * (1 - _loc6_),0,0,_loc4_ + _loc2_ * (0 - _loc4_) + _loc3_ * 0.143,_loc5_ + _loc2_ * (1 - _loc5_) + _loc3_ * 0.14,_loc6_ + _loc2_ * (0 - _loc6_) + _loc3_ * -0.283,0,0,_loc4_ + _loc2_ * (0 - _loc4_) + _loc3_ * (0 - (1 - _loc4_)),_loc5_ + _loc2_ * (0 - _loc5_) + _loc3_ * _loc5_,_loc6_ + _loc2_ * (1 - _loc6_) + _loc3_ * _loc6_,0,0,0,0,0,1,0]);
      }
      
      public function generateSpecialColorMatrix(param1:int, param2:Number = 0) : ColorMatrixFilter
      {
         var _loc3_:Array = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         switch(param1)
         {
            case MATRIX_BRIGHTNESS:
               if(param2 < -255 || param2 > 255)
               {
               }
               _loc3_ = [1,0,0,0,param2,0,1,0,0,param2,0,0,1,0,param2,0,0,0,1,0];
               break;
            case MATRIX_CONTRAST:
               if(param2 < 0 || param2 > 10)
               {
               }
               _loc3_ = [param2,0,0,0,128 * (1 - param2),0,param2,0,0,128 * (1 - param2),0,0,param2,0,128 * (1 - param2),0,0,0,1,0];
               break;
            case MATRIX_GREY:
               _loc3_ = [0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0];
               break;
            case MATRIX_NORMAL:
               _loc3_ = [1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,1,0];
               break;
            case MATRIX_REVERSE:
               _loc3_ = [-1,0,0,0,255,0,-1,0,0,255,0,0,-1,0,255,0,0,0,1,0];
               break;
            case MATRIX_SATURATION:
               if(param2 < -100 || param2 > 100)
               {
               }
               param2 = (param2 + 100) / 200 * 2;
               _loc3_ = [0.3086 * (1 - param2) + param2,0.6094 * (1 - param2),0.082 * (1 - param2),0,0,0.3086 * (1 - param2),0.6094 * (1 - param2) + param2,0.082 * (1 - param2),0,0,0.3086 * (1 - param2),0.6094 * (1 - param2),0.082 * (1 - param2) + param2,0,0,0,0,0,1,0];
               break;
            case MATRIX_BINARIZATION:
               _loc3_ = [0.3086 * 256,0.6094 * 256,0.082 * 256,0,-256 * param2,0.3086 * 256,0.6094 * 256,0.082 * 256,0,-256 * param2,0.3086 * 256,0.6094 * 256,0.082 * 256,0,-256 * param2,0,0,0,1,0];
               break;
            case MATRIX_HUE:
               _loc4_ = Math.cos(param2 * Math.PI / 180);
               _loc5_ = Math.sin(param2 * Math.PI / 180);
               _loc6_ = 0.213;
               _loc7_ = 0.715;
               _loc8_ = 0.072;
               _loc3_ = [_loc6_ + _loc4_ * (1 - _loc6_) + _loc5_ * (0 - _loc6_),_loc7_ + _loc4_ * (0 - _loc7_) + _loc5_ * (0 - _loc7_),_loc8_ + _loc4_ * (0 - _loc8_) + _loc5_ * (1 - _loc8_),0,0,_loc6_ + _loc4_ * (0 - _loc6_) + _loc5_ * 0.143,_loc7_ + _loc4_ * (1 - _loc7_) + _loc5_ * 0.14,_loc8_ + _loc4_ * (0 - _loc8_) + _loc5_ * -0.283,0,0,_loc6_ + _loc4_ * (0 - _loc6_) + _loc5_ * (0 - (1 - _loc6_)),_loc7_ + _loc4_ * (0 - _loc7_) + _loc5_ * _loc7_,_loc8_ + _loc4_ * (1 - _loc8_) + _loc5_ * _loc8_,0,0,0,0,0,1,0];
         }
         return new ColorMatrixFilter(_loc3_);
      }
      
      public function brightness(param1:DisplayObject, param2:Number) : void
      {
         param1.filters = [this.generateSpecialColorMatrix(MATRIX_BRIGHTNESS,param2)];
      }
      
      public function hue(param1:DisplayObject, param2:uint, param3:Number) : void
      {
         param1.filters = [this.generateToneColorMatrix(param2,param3)];
      }
      
      public function contrast(param1:DisplayObject, param2:Number) : void
      {
         param1.filters = [this.generateSpecialColorMatrix(MATRIX_CONTRAST,param2)];
      }
      
      public function saturation(param1:DisplayObject, param2:Number) : void
      {
         param1.filters = [this.generateSpecialColorMatrix(MATRIX_SATURATION,param2)];
      }
      
      public function reverse(param1:DisplayObject) : void
      {
         param1.filters = [this.generateSpecialColorMatrix(MATRIX_REVERSE)];
      }
      
      public function grey(param1:DisplayObject) : void
      {
         param1.filters = [this.generateSpecialColorMatrix(MATRIX_GREY)];
      }
      
      public function normal(param1:DisplayObject) : void
      {
         param1.filters = [this.generateSpecialColorMatrix(MATRIX_NORMAL)];
      }
      
      public function generateConvolutionMatrix(param1:Array, param2:int = 0) : ConvolutionFilter
      {
         var _loc4_:Number = NaN;
         var _loc5_:ConvolutionFilter = null;
         var _loc6_:int = 0;
         var _loc3_:Number = 0;
         for each(_loc4_ in param1)
         {
            _loc3_ += _loc4_;
         }
         _loc5_ = new ConvolutionFilter();
         _loc6_ = int(Math.sqrt(param1.length));
         _loc5_.matrixX = _loc6_;
         _loc5_.matrixY = _loc6_;
         _loc5_.matrix = param1;
         _loc5_.divisor = _loc3_;
         _loc5_.bias = 0;
         return _loc5_;
      }
      
      public function transformRelif(param1:DisplayObject) : void
      {
         param1.filters = [this.generateConvolutionMatrix(Relief)];
      }
      
      public function transformFuzzy(param1:DisplayObject) : void
      {
         param1.filters = [this.generateConvolutionMatrix(fuzzy)];
      }
      
      public function edgeDetect(param1:DisplayObject, param2:Number = 200) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:ConvolutionFilter = null;
         var _loc7_:int = 0;
         var _loc3_:Array = Laplacian;
         var _loc4_:Number = 0;
         for each(_loc5_ in _loc3_)
         {
            _loc4_ += _loc5_;
         }
         _loc6_ = new ConvolutionFilter();
         _loc7_ = int(Math.sqrt(_loc3_.length));
         _loc6_.matrixX = _loc7_;
         _loc6_.matrixY = _loc7_;
         _loc6_.matrix = _loc3_;
         _loc6_.divisor = _loc4_;
         _loc6_.bias = 0;
         param1.filters = [_loc6_,this.generateSpecialColorMatrix(MATRIX_REVERSE),this.generateSpecialColorMatrix(MATRIX_GREY),this.generateSpecialColorMatrix(MATRIX_BINARIZATION,param2)];
      }
      
      public function binarization(param1:DisplayObject, param2:Number) : void
      {
         param1.filters = [this.generateSpecialColorMatrix(MATRIX_BINARIZATION,param2)];
      }
   }
}

