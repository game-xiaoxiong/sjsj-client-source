package ui.base
{
   import cfg.*;
   import flash.display.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.text.*;
   import flash.ui.*;
   import utils.*;
   
   public class UIFactory
   {
      
      private static const reds:Vector.<Number> = new Vector.<Number>(0);
      
      private static const greens:Vector.<Number> = new Vector.<Number>(0);
      
      private static const blues:Vector.<Number> = new Vector.<Number>(0);
      
      private static const alphas:Vector.<Number> = new Vector.<Number>(0);
      
      private static const outpixbuf:Vector.<uint> = new Vector.<uint>(0);
      
      public function UIFactory()
      {
         super();
      }
      
      public static function mkTmpText(param1:int = 0, param2:int = 0, param3:Boolean = true, param4:Boolean = false, param5:String = "dynamic", param6:uint = 0, param7:Boolean = false, param8:Boolean = true) : TextField
      {
         var _loc9_:TextField = null;
         _loc9_ = new TextField();
         if(param1 == 0 && param2 == 0)
         {
            _loc9_.autoSize = TextFieldAutoSize.LEFT;
         }
         else
         {
            _loc9_.width = param1;
            _loc9_.height = param2;
         }
         _loc9_.border = param3;
         _loc9_.mouseEnabled = param4;
         _loc9_.type = param5;
         _loc9_.background = param6 != uint.MIN_VALUE;
         _loc9_.backgroundColor = param6;
         _loc9_.displayAsPassword = param7;
         _loc9_.tabEnabled = false;
         if(param8)
         {
            _loc9_.filters = ColorTool.BLACK_BORDER;
         }
         return _loc9_;
      }
      
      public static function getBitmap(param1:String, param2:Number = 0, param3:Number = 0, param4:Number = 0, param5:Number = 0, param6:int = 1) : Bitmap
      {
         var _loc7_:BitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap(param1,param6);
         var _loc8_:Bitmap = new Bitmap(_loc7_);
         if(param2 != 0 && param3 != 0)
         {
            _loc8_.width = param2;
            _loc8_.height = param3;
         }
         if(param4 != 0)
         {
            _loc8_.x = param4;
         }
         if(param5 != 0)
         {
            _loc8_.y = param5;
         }
         return _loc8_;
      }
      
      public static function cutoutBitmapData(param1:BitmapData, param2:Point, param3:Point, param4:Point = null) : BitmapData
      {
         if(param4 == null)
         {
            param4 = new Point(0,0);
         }
         var _loc5_:BitmapData = new BitmapData(param3.x,param3.y,true);
         var _loc6_:Rectangle = new Rectangle(param2.x,param2.y,param3.x,param3.y);
         _loc5_.copyPixels(param1,_loc6_,param4);
         return _loc5_;
      }
      
      public static function formatKeyCodeToChar(param1:uint) : String
      {
         var _loc2_:String = null;
         var _loc3_:RegExp = null;
         var _loc4_:String = "";
         var _loc5_:String = "";
         if(param1 > 300)
         {
            param1 -= 300;
            _loc5_ = "Shift + ";
         }
         switch(param1)
         {
            case Keyboard.UP:
               _loc4_ = "↑";
               break;
            case Keyboard.DOWN:
               _loc4_ = "↓";
               break;
            case Keyboard.LEFT:
               _loc4_ = "←";
               break;
            case Keyboard.RIGHT:
               _loc4_ = "→";
               break;
            case Keyboard.BACKSPACE:
               _loc4_ = "BackSpace";
               break;
            case Keyboard.CONTROL:
               _loc4_ = "Ctrl";
               break;
            case Keyboard.SPACE:
               _loc4_ = "空格";
               break;
            case Keyboard.NUMPAD_SUBTRACT:
               _loc4_ = "-";
               break;
            case Keyboard.NUMPAD_ADD:
               _loc4_ = "+";
               break;
            case Keyboard.NUMPAD_MULTIPLY:
               _loc4_ = "*";
               break;
            case Keyboard.NUMPAD_DIVIDE:
               _loc4_ = "/";
               break;
            case 186:
               _loc4_ = ";";
               break;
            case 187:
               _loc4_ = "=";
               break;
            case 188:
               _loc4_ = ",";
               break;
            case 189:
               _loc4_ = "-";
               break;
            case 190:
               _loc4_ = ".";
               break;
            case 191:
               _loc4_ = "/";
               break;
            case 192:
               _loc4_ = "`";
               break;
            case 219:
               _loc4_ = "[";
               break;
            case 220:
               _loc4_ = "\\";
               break;
            case 221:
               _loc4_ = "]";
               break;
            case 222:
               _loc4_ = "\'";
               break;
            case Keyboard.NUMPAD_0:
               _loc4_ = "N0";
               break;
            case Keyboard.NUMPAD_1:
               _loc4_ = "N1";
               break;
            case Keyboard.NUMPAD_2:
               _loc4_ = "N2";
               break;
            case Keyboard.NUMPAD_3:
               _loc4_ = "N3";
               break;
            case Keyboard.NUMPAD_4:
               _loc4_ = "N4";
               break;
            case Keyboard.NUMPAD_5:
               _loc4_ = "N5";
               break;
            case Keyboard.NUMPAD_6:
               _loc4_ = "N6";
               break;
            case Keyboard.NUMPAD_7:
               _loc4_ = "N7";
               break;
            case Keyboard.NUMPAD_8:
               _loc4_ = "N8";
               break;
            case Keyboard.NUMPAD_9:
               _loc4_ = "N9";
               break;
            default:
               _loc2_ = String.fromCharCode(param1).toUpperCase();
               _loc3_ = /[\dA-Z]/;
               if(_loc3_.test(_loc2_))
               {
                  _loc4_ = _loc2_;
               }
               else
               {
                  _loc4_ = "";
               }
         }
         if(_loc4_ != "")
         {
            return _loc5_ + _loc4_;
         }
         return _loc4_;
      }
      
      public static function getScaledBitmap(param1:BitmapData, param2:Rectangle, param3:uint, param4:uint) : BitmapData
      {
         var _loc5_:BitmapData = null;
         var _loc6_:BitmapData = null;
         var _loc7_:BitmapData = null;
         var _loc8_:BitmapData = null;
         var _loc9_:BitmapData = null;
         var _loc10_:BitmapData = null;
         var _loc11_:BitmapData = null;
         var _loc12_:BitmapData = null;
         var _loc13_:BitmapData = null;
         var _loc14_:Shape = new Shape();
         var _loc15_:Rectangle = new Rectangle();
         var _loc16_:Point = new Point();
         if(param2.x > 0 && param2.y > 0)
         {
            _loc15_.x = 0;
            _loc15_.y = 0;
            _loc15_.width = param2.x;
            _loc15_.height = param2.y;
            _loc5_ = new BitmapData(_loc15_.width,_loc15_.height,true,0);
            _loc5_.copyPixels(param1,_loc15_,_loc16_,param1,_loc15_.topLeft);
            _loc14_.graphics.beginBitmapFill(_loc5_,null,false);
            _loc14_.graphics.drawRect(0,0,_loc5_.width,_loc5_.height);
            _loc14_.graphics.endFill();
         }
         if(param1.width - param2.right > 0 && param2.y > 0)
         {
            _loc15_.x = param2.right;
            _loc15_.y = 0;
            _loc15_.width = param1.width - param2.right;
            _loc15_.height = param2.y;
            _loc6_ = new BitmapData(_loc15_.width,_loc15_.height,true,0);
            _loc6_.copyPixels(param1,_loc15_,_loc16_,param1,_loc15_.topLeft);
            _loc14_.graphics.beginBitmapFill(_loc6_,new Matrix(1,0,0,1,param3 - _loc6_.width,0),false);
            _loc14_.graphics.drawRect(param3 - _loc6_.width,0,_loc6_.width,_loc6_.height);
            _loc14_.graphics.endFill();
         }
         if(param2.left > 0 && param1.height - param2.bottom > 0)
         {
            _loc15_.x = 0;
            _loc15_.y = param2.bottom;
            _loc15_.width = param2.left;
            _loc15_.height = param1.height - param2.bottom;
            _loc7_ = new BitmapData(_loc15_.width,_loc15_.height,true,0);
            _loc7_.copyPixels(param1,_loc15_,_loc16_,param1,_loc15_.topLeft);
            _loc14_.graphics.beginBitmapFill(_loc7_,new Matrix(1,0,0,1,0,param4 - _loc15_.height),false);
            _loc14_.graphics.drawRect(0,param4 - _loc7_.height,_loc7_.width,_loc7_.height);
            _loc14_.graphics.endFill();
         }
         if(param1.width - param2.right > 0 && param1.height - param2.bottom > 0)
         {
            _loc15_.x = param2.right;
            _loc15_.y = param2.bottom;
            _loc15_.width = param1.width - param2.right;
            _loc15_.height = param1.height - param2.bottom;
            _loc8_ = new BitmapData(_loc15_.width,_loc15_.height,true,0);
            _loc8_.copyPixels(param1,_loc15_,_loc16_,param1,_loc15_.topLeft);
            _loc14_.graphics.beginBitmapFill(_loc8_,new Matrix(1,0,0,1,param3 - _loc8_.width,param4 - _loc8_.height),false);
            _loc14_.graphics.drawRect(param3 - _loc8_.width,param4 - _loc8_.height,_loc8_.width,_loc8_.height);
            _loc14_.graphics.endFill();
         }
         if(param2.width > 0 && param2.top > 0)
         {
            _loc15_.x = param2.left;
            _loc15_.y = 0;
            _loc15_.width = param2.width;
            _loc15_.height = param2.top;
            _loc9_ = new BitmapData(_loc15_.width,_loc15_.height,true,0);
            _loc9_.copyPixels(param1,_loc15_,_loc16_,param1,_loc15_.topLeft);
            _loc14_.graphics.beginBitmapFill(_loc9_,new Matrix(1,0,0,1,Boolean(_loc5_) ? _loc5_.width : 0),true);
            _loc14_.graphics.drawRect(Boolean(_loc5_) ? _loc5_.width : 0,0,param3 - param2.left - (param1.width - param2.right),_loc9_.height);
            _loc14_.graphics.endFill();
         }
         if(param2.width > 0 && param2.bottom > 0)
         {
            _loc15_.x = param2.left;
            _loc15_.y = param2.bottom;
            _loc15_.width = param2.width;
            _loc15_.height = param1.height - param2.bottom;
            _loc12_ = new BitmapData(_loc15_.width,_loc15_.height,true,0);
            _loc12_.copyPixels(param1,_loc15_,_loc16_,param1,_loc15_.topLeft);
            _loc14_.graphics.beginBitmapFill(_loc12_,new Matrix(1,0,0,1,Boolean(_loc7_) ? _loc7_.width : 0,param4 - _loc12_.height),true);
            _loc14_.graphics.drawRect(Boolean(_loc7_) ? _loc7_.width : 0,param4 - _loc12_.height,param3 - param2.left - (param1.width - param2.right),_loc12_.height);
            _loc14_.graphics.endFill();
         }
         if(param2.height > 0 && param2.left > 0)
         {
            _loc15_.x = 0;
            _loc15_.y = param2.top;
            _loc15_.width = param2.left;
            _loc15_.height = param2.height;
            _loc10_ = new BitmapData(_loc15_.width,_loc15_.height,true,0);
            _loc10_.copyPixels(param1,_loc15_,_loc16_,param1,_loc15_.topLeft);
            _loc14_.graphics.beginBitmapFill(_loc10_,new Matrix(1,0,0,1,0,Boolean(_loc5_) ? _loc5_.height : 0),true);
            _loc14_.graphics.drawRect(0,Boolean(_loc5_) ? _loc5_.height : 0,_loc10_.width,param4 - param2.top - (param1.height - param2.bottom));
            _loc14_.graphics.endFill();
         }
         if(param2.height > 0 && param1.width - param2.right > 0)
         {
            _loc15_.x = param2.right;
            _loc15_.y = param2.top;
            _loc15_.width = param1.width - param2.right;
            _loc15_.height = param2.height;
            _loc11_ = new BitmapData(_loc15_.width,_loc15_.height,true,0);
            _loc11_.copyPixels(param1,_loc15_,_loc16_,param1,_loc15_.topLeft);
            _loc14_.graphics.beginBitmapFill(_loc11_,new Matrix(1,0,0,1,param3 - _loc11_.width,Boolean(_loc6_) ? _loc6_.height : 0),true);
            _loc14_.graphics.drawRect(param3 - _loc11_.width,Boolean(_loc6_) ? _loc6_.height : 0,_loc11_.width,param4 - param2.top - (param1.height - param2.bottom));
            _loc14_.graphics.endFill();
         }
         if(param2.width > 0 && param2.height > 0)
         {
            _loc15_.x = param2.left;
            _loc15_.y = param2.top;
            _loc15_.width = param2.width;
            _loc15_.height = param2.height;
            _loc13_ = new BitmapData(_loc15_.width,_loc15_.height,true,0);
            _loc13_.copyPixels(param1,_loc15_,_loc16_,param1,_loc15_.topLeft);
            _loc14_.graphics.beginBitmapFill(_loc13_,new Matrix(1,0,0,1,_loc15_.x,_loc15_.y),true);
            _loc14_.graphics.drawRect(_loc15_.x,_loc15_.y,param3 - _loc15_.x - (param1.width - param2.right),param4 - _loc15_.y - (param1.height - param2.bottom));
            _loc14_.graphics.endFill();
         }
         var _loc17_:BitmapData = new BitmapData(param3,param4,true,0);
         _loc17_.draw(_loc14_);
         if(Boolean(_loc5_))
         {
            _loc5_.dispose();
         }
         if(Boolean(_loc6_))
         {
            _loc6_.dispose();
         }
         if(Boolean(_loc7_))
         {
            _loc7_.dispose();
         }
         if(Boolean(_loc8_))
         {
            _loc8_.dispose();
         }
         if(Boolean(_loc10_))
         {
            _loc10_.dispose();
         }
         if(Boolean(_loc11_))
         {
            _loc11_.dispose();
         }
         if(Boolean(_loc9_))
         {
            _loc9_.dispose();
         }
         if(Boolean(_loc12_))
         {
            _loc12_.dispose();
         }
         if(Boolean(_loc13_))
         {
            _loc13_.dispose();
         }
         return _loc17_;
      }
      
      public static function getBlackGlowFilter() : Array
      {
         var _loc1_:GlowFilter = new GlowFilter();
         _loc1_.color = 0;
         _loc1_.alpha = 1;
         _loc1_.blurX = 2;
         _loc1_.blurY = 2;
         _loc1_.strength = 2;
         _loc1_.quality = BitmapFilterQuality.MEDIUM;
         return [_loc1_];
      }
      
      public static function getStrHTML(param1:String, param2:String) : String
      {
         var t_face:*;
         var t_taskXML:* = undefined;
         var t_size:* = undefined;
         var t_color:* = undefined;
         var t_bold:* = undefined;
         var t_str:* = undefined;
         var _fontSetID:* = undefined;
         var _str:* = undefined;
         var _arg1:String = param1;
         var _arg2:String = param2;
         t_taskXML = null;
         t_size = null;
         t_color = null;
         t_bold = null;
         t_str = null;
         _fontSetID = _arg1;
         _str = _arg2;
         t_taskXML = Global.g_ResourcesManager.namespace1::getResXML("fontSet");
         if(t_taskXML == null)
         {
            return _str;
         }
         t_face = t_taskXML.item.(@id == _fontSetID).@face;
         t_size = t_taskXML.item.(@id == _fontSetID).@size;
         t_color = t_taskXML.item.(@id == _fontSetID).@color;
         t_bold = t_taskXML.item.(@id == _fontSetID).@bold;
         t_str = "<font";
         if(t_size != "")
         {
            t_str += " size=\'" + t_size + "\'";
         }
         if(t_face != "")
         {
            t_str += " face=\'" + t_face + "\'";
         }
         if(t_color != "")
         {
            t_str += " color=\'" + t_color + "\'";
         }
         t_str += ">";
         if(t_bold == "0")
         {
            return t_str + _str + "</font>";
         }
         return t_str + "<b>" + _str + "</b>" + "</font>";
      }
      
      public static function getHtmlHead(param1:int) : Array
      {
         var t_face:*;
         var t_arr:* = undefined;
         var t_taskXML:* = undefined;
         var t_size:* = undefined;
         var t_color:* = undefined;
         var t_bold:* = undefined;
         var t_str:* = undefined;
         var _fontSetID:* = undefined;
         var _arg1:int = param1;
         t_arr = null;
         t_taskXML = null;
         t_size = null;
         t_color = null;
         t_bold = null;
         t_str = null;
         _fontSetID = _arg1;
         t_arr = new Array();
         t_taskXML = Global.g_ResourcesManager.namespace1::getResXML("fontSet");
         if(t_taskXML == null)
         {
            return null;
         }
         t_face = t_taskXML.item.(@id == _fontSetID).@face;
         t_size = t_taskXML.item.(@id == _fontSetID).@size;
         t_color = t_taskXML.item.(@id == _fontSetID).@color;
         t_bold = t_taskXML.item.(@id == _fontSetID).@bold;
         t_str = "<font";
         if(t_size != "")
         {
            t_str += " size=\'" + t_size + "\'";
         }
         if(t_face != "")
         {
            t_str += " face=\'" + t_face + "\'";
         }
         if(t_color != "")
         {
            t_str += " color=\'" + t_color + "\'";
         }
         t_str += ">";
         if(t_bold == "0")
         {
            t_arr[0] = t_str;
            t_arr[1] = "</font>";
         }
         else
         {
            t_arr[0] = t_str + "<b>";
            t_arr[1] = "</b>" + "</font>";
         }
         return t_arr;
      }
      
      public static function nameQuality(param1:String, param2:uint, param3:Boolean = true) : String
      {
         var _loc4_:String = "";
         var _loc5_:String = "";
         var _loc6_:String = "";
         switch(param2)
         {
            case constCFG.QUALITY_1:
               _loc4_ = "#FFFFFF";
               break;
            case constCFG.QUALITY_2:
               _loc4_ = "#00FF30";
               break;
            case constCFG.QUALITY_3:
               _loc4_ = "#0A2FF0";
               break;
            case constCFG.QUALITY_4:
               _loc4_ = "#FF01F0";
               break;
            case constCFG.QUALITY_5:
               _loc4_ = "#FFB400";
         }
         if(param3)
         {
            _loc5_ = "<b>";
            _loc6_ = "</b>";
         }
         return _loc5_ + "<font color=\'" + _loc4_ + "\'>" + param1 + "</font>" + _loc6_;
      }
      
      public static function getHtmlText(param1:String, param2:String = "#FFFF00", param3:int = 13) : String
      {
         return "<font color=\'" + param2 + "\' size=\'" + param3 + "\'>" + param1 + "</font>";
      }
      
      public static function getHbg(param1:String, param2:String, param3:String, param4:Number) : Bitmap
      {
         var _loc5_:Bitmap = null;
         var _loc6_:Sprite = new Sprite();
         var _loc7_:BitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap(param1);
         var _loc8_:BitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap(param2);
         var _loc9_:BitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap(param3);
         var _loc10_:Bitmap = new Bitmap(_loc7_);
         var _loc11_:Bitmap = new Bitmap(_loc8_);
         var _loc12_:Bitmap = new Bitmap(_loc9_);
         _loc11_.width = param4 - _loc10_.width - _loc12_.width;
         _loc10_.x = 0;
         _loc10_.y = 0;
         _loc6_.addChild(_loc10_);
         _loc11_.x = _loc10_.width;
         _loc11_.y = 0;
         _loc6_.addChild(_loc11_);
         _loc12_.x = _loc11_.x + _loc11_.width;
         _loc12_.y = 0;
         _loc6_.addChild(_loc12_);
         var _loc13_:BitmapData = new BitmapData(param4,_loc10_.height,true,0);
         _loc13_.draw(_loc6_);
         return new Bitmap(_loc13_,"auto",true);
      }
      
      public static function getVbg(param1:String, param2:String, param3:String, param4:Number) : Bitmap
      {
         var _loc5_:Bitmap = null;
         var _loc6_:Sprite = new Sprite();
         var _loc7_:BitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap(param1);
         var _loc8_:BitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap(param2);
         var _loc9_:BitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap(param3);
         var _loc10_:Bitmap = new Bitmap(_loc7_);
         var _loc11_:Bitmap = new Bitmap(_loc8_);
         var _loc12_:Bitmap = new Bitmap(_loc9_);
         _loc11_.height = param4 - _loc10_.height - _loc12_.height;
         _loc10_.x = 0;
         _loc10_.y = 0;
         _loc6_.addChild(_loc10_);
         _loc11_.x = _loc10_.x;
         _loc11_.y = _loc10_.height;
         _loc6_.addChild(_loc11_);
         _loc12_.x = 0;
         _loc12_.y = _loc10_.y + _loc10_.height + _loc11_.height;
         _loc6_.addChild(_loc12_);
         var _loc13_:BitmapData = new BitmapData(_loc10_.width,param4,true,0);
         _loc13_.draw(_loc6_);
         return new Bitmap(_loc13_,"auto",true);
      }
      
      public static function getPropQualityColor(param1:uint) : uint
      {
         var _loc2_:uint = 0;
         switch(param1)
         {
            case constCFG.QUALITY_1:
               _loc2_ = 16777215;
               break;
            case constCFG.QUALITY_2:
               _loc2_ = 65328;
               break;
            case constCFG.QUALITY_3:
               _loc2_ = 41727;
               break;
            case constCFG.QUALITY_4:
               _loc2_ = 16712176;
               break;
            case constCFG.QUALITY_5:
               _loc2_ = 16757760;
         }
         return _loc2_;
      }
      
      private static function makeAccumBuffers(param1:int) : void
      {
         reds.fixed = false;
         reds.length = param1;
         reds.fixed = true;
         greens.fixed = false;
         greens.length = param1;
         greens.fixed = true;
         blues.fixed = false;
         blues.length = param1;
         blues.fixed = true;
         alphas.fixed = false;
         alphas.length = param1;
         alphas.fixed = true;
         outpixbuf.fixed = false;
         outpixbuf.length = param1;
         outpixbuf.fixed = true;
      }
      
      public static function scale(param1:BitmapData, param2:int, param3:int) : BitmapData
      {
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:int = 0;
         var _loc21_:int = 0;
         var _loc22_:Number = NaN;
         var _loc23_:uint = 0;
         var _loc24_:Number = NaN;
         var _loc4_:int = param1.width;
         var _loc5_:int = param1.height;
         var _loc6_:BitmapData = new BitmapData(param2,param3,true);
         makeAccumBuffers(param2);
         var _loc7_:int = 0;
         var _loc8_:int = param3;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         while(_loc7_ < _loc5_)
         {
            if(_loc10_ == 0)
            {
               _loc20_ = 0;
               while(_loc20_ < param2)
               {
                  alphas[_loc20_] = reds[_loc20_] = greens[_loc20_] = blues[_loc20_] = 0;
                  _loc20_++;
               }
               _loc10_ = _loc5_;
            }
            if(_loc8_ < _loc10_)
            {
               _loc11_ = _loc8_;
            }
            else
            {
               _loc11_ = _loc10_;
            }
            _loc12_ = 0;
            _loc13_ = 0;
            _loc14_ = 0;
            _loc15_ = _loc4_;
            _loc16_ = 0;
            _loc17_ = 0;
            _loc18_ = 0;
            _loc19_ = 0;
            while(_loc12_ < _loc4_)
            {
               if(_loc14_ == 0)
               {
                  _loc14_ = param2;
                  _loc23_ = param1.getPixel32(_loc12_,_loc7_);
                  _loc16_ = _loc23_ >>> 24;
                  _loc17_ = _loc23_ >> 16 & 0xFF;
                  _loc18_ = _loc23_ >> 8 & 0xFF;
                  _loc19_ = _loc23_ & 0xFF;
                  if(_loc16_ != 255)
                  {
                     _loc24_ = _loc16_ / 255;
                     _loc17_ *= _loc24_;
                     _loc18_ *= _loc24_;
                     _loc19_ *= _loc24_;
                  }
               }
               if(_loc14_ < _loc15_)
               {
                  _loc21_ = _loc14_;
               }
               else
               {
                  _loc21_ = _loc15_;
               }
               _loc22_ = Number(_loc21_) * _loc11_;
               alphas[_loc13_] += _loc22_ * _loc16_;
               reds[_loc13_] += _loc22_ * _loc17_;
               greens[_loc13_] += _loc22_ * _loc18_;
               blues[_loc13_] += _loc22_ * _loc19_;
               _loc14_ = _loc14_ - _loc21_;
               if(_loc14_ == 0)
               {
                  _loc12_++;
               }
               _loc15_ = _loc15_ - _loc21_;
               if(_loc15_ == 0)
               {
                  _loc13_++;
                  _loc15_ = _loc4_;
               }
            }
            _loc10_ = _loc10_ - _loc11_;
            if(_loc10_ == 0)
            {
               row(outpixbuf,_loc4_,_loc5_,param2);
               do
               {
                  _loc6_.setVector(new Rectangle(0,_loc9_,param2,1),outpixbuf);
                  _loc9_++;
               }
               while(_loc8_ = _loc8_ - _loc11_, _loc8_ >= _loc11_ && _loc11_ == _loc5_);
            }
            else
            {
               _loc8_ -= _loc11_;
            }
            if(_loc8_ == 0)
            {
               _loc8_ = param3;
               _loc7_++;
            }
         }
         return _loc6_;
      }
      
      private static function row(param1:Vector.<uint>, param2:int, param3:int, param4:int) : void
      {
         var _loc7_:Number = NaN;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc5_:Number = Number(param2) * param3;
         var _loc6_:int = 0;
         while(_loc6_ < param4)
         {
            _loc7_ = _loc5_;
            _loc8_ = Math.round(alphas[_loc6_] / _loc7_);
            if(_loc8_ <= 0)
            {
               _loc8_ = 0;
            }
            else if(_loc8_ >= 255)
            {
               _loc8_ = 255;
            }
            else
            {
               _loc7_ = alphas[_loc6_] / 255;
            }
            _loc9_ = Math.round(reds[_loc6_] / _loc7_);
            _loc10_ = Math.round(greens[_loc6_] / _loc7_);
            _loc11_ = Math.round(blues[_loc6_] / _loc7_);
            if(_loc9_ < 0)
            {
               _loc9_ = 0;
            }
            else if(_loc9_ > 255)
            {
               _loc9_ = 255;
            }
            if(_loc10_ < 0)
            {
               _loc10_ = 0;
            }
            else if(_loc10_ > 255)
            {
               _loc10_ = 255;
            }
            if(_loc11_ < 0)
            {
               _loc11_ = 0;
            }
            else if(_loc11_ > 255)
            {
               _loc11_ = 255;
            }
            param1[_loc6_] = _loc8_ << 24 | _loc9_ << 16 | _loc10_ << 8 | _loc11_;
            _loc6_++;
         }
      }
      
      public function AreaAvgScale() : *
      {
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
