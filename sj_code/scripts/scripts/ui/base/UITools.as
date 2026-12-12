package ui.base
{
   import cfg.Global;
   import cfg.GlobalResource;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import utils.ColorTool;
   
   public class UITools
   {
      
      public function UITools()
      {
         super();
      }
      
      public static function drawTabBarBottomLine(param1:Shape, param2:int, param3:int, param4:int = 0) : void
      {
         var _loc5_:Graphics = param1.graphics;
         var _loc6_:int = 1;
         var _loc7_:int = param2;
         var _loc8_:int = param3;
         _loc5_.clear();
         _loc5_.beginFill(26518);
         _loc5_.drawRect(_loc8_,0,_loc7_ - _loc8_,_loc6_);
         _loc5_.endFill();
      }
      
      public static function addBtimapToShap(param1:Shape, param2:String, param3:int, param4:int) : void
      {
         var _loc5_:BitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap(param2);
         drawBtimapToShap(param1,_loc5_,param3,param4);
      }
      
      public static function drawBtimapToShap(param1:Shape, param2:BitmapData, param3:int, param4:int) : void
      {
         var _loc5_:Graphics = param1.graphics;
         var _loc6_:Matrix = new Matrix();
         _loc6_.tx = param3;
         _loc6_.ty = param4;
         _loc5_.beginBitmapFill(param2,_loc6_);
         _loc5_.drawRect(param3,param4,param2.width,param2.height);
         _loc5_.endFill();
      }
      
      public static function getDisplayObjectBg(param1:Class, param2:int, param3:int, param4:int, param5:int) : DisplayObject
      {
         var _loc6_:DisplayObject = null;
         _loc6_ = GlobalResource.getDisplayObject(param1);
         (_loc6_ as Sprite).mouseChildren = false;
         (_loc6_ as Sprite).mouseEnabled = false;
         _loc6_.width = param2;
         _loc6_.height = param3;
         _loc6_.x = param4;
         _loc6_.y = param5;
         return _loc6_;
      }
      
      public static function getBitmap(param1:String, param2:int = 1) : Bitmap
      {
         var _loc3_:BitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap(param1,param2);
         return new Bitmap(_loc3_);
      }
      
      public static function setButtonEnable(param1:SimpleButton, param2:Boolean) : void
      {
         if(param2)
         {
            param1.filters = null;
            param1.mouseEnabled = true;
         }
         else
         {
            param1.filters = ColorTool.FILTER_GREY_COLOR;
            param1.mouseEnabled = false;
         }
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
