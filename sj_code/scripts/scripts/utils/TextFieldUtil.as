package utils
{
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import wx.component.Label;
   import wx.component.TextArea;
   
   public class TextFieldUtil
   {
      
      public static const FontColor_Black:uint = 0;
      
      public static const FontColor_White:uint = 16777215;
      
      public static const FontColor_Yellow:uint = 16776960;
      
      public static const FontColor_Red:uint = 16711680;
      
      public static const FontColor_Orange:uint = 16744192;
      
      public static const FontColor_Green:uint = 11206400;
      
      public static const FontColor_Blue:uint = 52479;
      
      public static const ColorString_White:String = "FFFFFF";
      
      public static const ColorString_Yellow:String = "FFFF00";
      
      public static const ColorString_Red:String = "FF0000";
      
      public static const ColorString_Green:String = "00FF00";
      
      public static const FontBorder:Array = [new GlowFilter(0,1,2,2,10,1)];
      
      public static const VipBorder:Array = [new GlowFilter(16737792,1,4,4,2,1)];
      
      public function TextFieldUtil()
      {
         super();
      }
      
      public static function getCommonTextFormat() : TextFormat
      {
         var _loc1_:TextFormat = null;
         _loc1_ = new TextFormat(null,13,FontColor_Yellow,false);
         _loc1_.align = TextFormatAlign.LEFT;
         return _loc1_;
      }
      
      public static function getCommonTextField(param1:uint = 16776960) : TextField
      {
         var _loc2_:TextField = null;
         var _loc3_:TextFormat = null;
         _loc3_ = getCommonTextFormat();
         _loc3_.color = param1;
         _loc2_ = new TextField();
         _loc2_.mouseEnabled = false;
         _loc2_.tabEnabled = false;
         _loc2_.selectable = false;
         _loc2_.autoSize = TextFieldAutoSize.LEFT;
         _loc2_.defaultTextFormat = _loc3_;
         _loc2_.filters = ColorTool.BLACK_BORDER;
         return _loc2_;
      }
      
      public static function getCenterTextField(param1:uint = 16776960, param2:int = 13, param3:Boolean = false) : TextField
      {
         var _loc4_:TextField = null;
         var _loc5_:TextFormat = null;
         _loc5_ = new TextFormat(null,param2,param1,param3);
         _loc5_.align = TextFormatAlign.CENTER;
         _loc4_ = new TextField();
         _loc4_.mouseEnabled = false;
         _loc4_.tabEnabled = false;
         _loc4_.selectable = false;
         _loc4_.autoSize = TextFieldAutoSize.CENTER;
         _loc4_.defaultTextFormat = _loc5_;
         _loc4_.filters = ColorTool.BLACK_BORDER;
         return _loc4_;
      }
      
      public static function getHtmlFont(param1:String, param2:String = "FFFF00", param3:int = 0) : String
      {
         var _loc4_:String = null;
         if(param3 != 0)
         {
            _loc4_ = "<font size=\"" + param3.toString() + "\" color=\"#" + param2 + "\">" + param1 + "</font>";
         }
         else
         {
            _loc4_ = "<font color=\"#" + param2 + "\">" + param1 + "</font>";
         }
         return _loc4_;
      }
      
      public static function getOneLabel(param1:int, param2:int, param3:uint = 16776960) : Label
      {
         var _loc4_:Label = null;
         _loc4_ = new Label();
         _loc4_.fontColor = param3;
         _loc4_.filters = ColorTool.BLACK_BORDER;
         _loc4_.setActualSize(param1,param2);
         _loc4_.mouseEnabled = false;
         return _loc4_;
      }
      
      public static function getOneTextArea(param1:int, param2:int, param3:uint = 16776960) : TextArea
      {
         var _loc4_:TextArea = null;
         _loc4_ = new TextArea();
         _loc4_.fontColor = param3;
         _loc4_.filters = ColorTool.BLACK_BORDER;
         _loc4_.setActualSize(param1,param2);
         _loc4_.mouseEnabled = false;
         return _loc4_;
      }
   }
}

