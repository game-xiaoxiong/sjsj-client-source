package utils
{
   import flash.display.*;
   import flash.filters.*;
   import flash.geom.ColorTransform;
   
   public class ColorTool
   {
      
      private static const MATRIX_BLANK:Array = [];
      
      private static const MATRIX_RED:ColorMatrixFilter = new ColorMatrixFilter([1.5,0,0,0,0,0,0.5,0,0,0,0,0,0.5,0,0,0,0,0,1,0]);
      
      private static const MATRIX_GREEN:ColorMatrixFilter = new ColorMatrixFilter([0.5,0,0,0,0,0,1.5,0,0,0,0,0,0.5,0,0,0,0,0,1,0]);
      
      private static const MATRIX_BLACK:ColorMatrixFilter = new ColorMatrixFilter([0.3,0,0,0,0,0,0.3,0,0,0,0,0,0.3,0,0,0,0,0,1,0]);
      
      private static const MATRIX_WIHTE:ColorMatrixFilter = new ColorMatrixFilter([2,0,0,0,0,0,2,0,0,0,0,0,2,0,0,0,0,0,1,0]);
      
      private static const COLORS:Array = [new ColorMatrixFilter([1.5,0,0,0,0,0,0.5,0,0,0,0,0,0.5,0,0,0,0,0,1,0]),new ColorMatrixFilter([0.5,0,0,0,0,0,1.5,0,0,0,0,0,0.5,0,0,0,0,0,1,0]),new ColorMatrixFilter([0.3,0,0,0,0,0,0.3,0,0,0,0,0,0.3,0,0,0,0,0,1,0]),new ColorMatrixFilter([2,0,0,0,0,0,2,0,0,0,0,0,2,0,0,0,0,0,1,0])];
      
      public static const FILTER_GREY_COLOR:Array = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
      
      public static const FILTER_RED_COLOR:Array = [new ColorMatrixFilter([1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0])];
      
      public static const FILTER_BLACK_COLOR:Array = [new ColorMatrixFilter([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0])];
      
      private static const STROKES:Array = [[new GlowFilter(16711680,1,5,5,2,BitmapFilterQuality.HIGH)],[new GlowFilter(16770048,1,5,5,2,BitmapFilterQuality.HIGH)],[new GlowFilter(10419455,1,5,5,2,BitmapFilterQuality.HIGH)],[new GlowFilter(3603457,1,5,5,2,BitmapFilterQuality.HIGH)],[new GlowFilter(9803157,1,5,5,2,BitmapFilterQuality.HIGH)],[new GlowFilter(7983615,1,5,5,2,BitmapFilterQuality.HIGH)],[new GlowFilter(0,1,5,5,2,BitmapFilterQuality.HIGH),new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])],[new GlowFilter(255,1,5,5,2,3)]];
      
      private static var m_whiteFilter:ColorMatrixFilter = new ColorMatrixFilter([1,0,0,0,255,0,1,0,0,255,0,0,1,0,255,0,0,0,1,0]);
      
      private static var m_colorFilter:ColorMatrixFilter = new ColorMatrixFilter();
      
      private static var m_filterButtonGray:DropShadowFilter = new DropShadowFilter(5,45,0,1,25,25,1,1,true);
      
      private static var brightFilter:ColorMatrix = new ColorMatrix();
      
      private static var colorMatrixFilter:ColorMatrixFilter = new ColorMatrixFilter();
      
      public static var BLACK_BORDER:Array = [new GlowFilter(0,1,2,2,10)];
      
      public static var YELLOW_GLOWFILTER:GlowFilter = new GlowFilter(16776960,1,10,10,2,BitmapFilterQuality.LOW);
      
      public function ColorTool()
      {
         super();
      }
      
      public static function addColor(param1:int, param2:DisplayObject) : void
      {
         if(Boolean(COLORS[param1]))
         {
            param2.filters = [COLORS[param1]];
         }
      }
      
      public static function removeColor(param1:int, param2:DisplayObject) : void
      {
         param2.filters = [];
      }
      
      public static function addStroke(param1:int, param2:DisplayObject) : void
      {
         if(Boolean(STROKES[param1]))
         {
            param2.filters = STROKES[param1];
         }
      }
      
      public static function whiteTarget(param1:DisplayObject) : void
      {
         param1.filters = [m_whiteFilter];
      }
      
      public static function removeStroke(param1:int, param2:DisplayObject) : void
      {
         param2.filters = [];
      }
      
      public static function addOverAllColor(param1:uint, param2:DisplayObject) : void
      {
         var _loc3_:Number = (param1 >> 16) / 128;
         var _loc4_:Number = ((param1 & 0xFF00) >> 8) / 128;
         var _loc5_:Number = (param1 & 0xFF) / 128;
         m_colorFilter.matrix = [_loc3_,0,0,0,0,0,_loc4_,0,0,0,0,0,_loc5_,0,0,0,0,0,1,0];
         param2.filters = [m_colorFilter];
      }
      
      public static function setButtonGrayFilter(param1:DisplayObject) : void
      {
         param1.filters = [m_filterButtonGray];
      }
      
      public static function setButtonBrightFilter(param1:DisplayObject) : void
      {
         brightFilter.clear();
         brightFilter.adjustBrightness(56);
         brightFilter.adjustContrast(35);
         brightFilter.adjustHue(6);
         colorMatrixFilter.matrix = brightFilter;
         param1.filters = [colorMatrixFilter];
      }
      
      public static function setDisplayObjectRed(param1:DisplayObject) : void
      {
         param1.filters = ColorTool.FILTER_RED_COLOR;
      }
      
      public static function changeBrightness(param1:DisplayObject, param2:Number) : void
      {
         var _loc3_:ColorTransform = param1.transform.colorTransform;
         var _loc4_:Array = param1.filters;
         if(param2 >= 0)
         {
            if(param2 > 1)
            {
               param2 = 1;
            }
            _loc3_.redMultiplier = 1 - param2;
            _loc3_.greenMultiplier = 1 - param2;
            _loc3_.blueMultiplier = 1 - param2;
            _loc3_.redOffset = 255 * param2;
            _loc3_.greenOffset = 255 * param2;
            _loc3_.blueOffset = 255 * param2;
         }
         else
         {
            param2 = Math.abs(param2);
            if(param2 > 1)
            {
               param2 = 1;
            }
            _loc3_.redMultiplier = 1 - param2;
            _loc3_.greenMultiplier = 1 - param2;
            _loc3_.blueMultiplier = 1 - param2;
            _loc3_.redOffset = 0;
            _loc3_.greenOffset = 0;
            _loc3_.blueOffset = 0;
         }
         param1.transform.colorTransform = _loc3_;
         param1.filters = _loc4_;
      }
   }
}

