package func.saveBitmap
{
   import com.adobe.images.JPGEncoder;
   import com.adobe.images.PNGEncoder;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.geom.Matrix;
   import flash.net.FileReference;
   import flash.utils.ByteArray;
   
   public class SaveBitmapUtils
   {
      
      public function SaveBitmapUtils()
      {
         super();
      }
      
      public static function SaveBitmap(param1:DisplayObject, param2:String) : void
      {
         var _loc5_:BitmapData = new BitmapData(1000,1000);
         var _loc7_:Matrix = new Matrix();
         _loc7_.tx = 137;
         _loc7_.ty = 250;
         _loc5_.draw(param1,_loc7_);
         var _loc6_:JPGEncoder = new JPGEncoder(100);
         var _loc4_:ByteArray = _loc6_.encode(_loc5_);
         var _loc3_:FileReference = new FileReference();
         _loc3_.save(_loc4_,param2 + ".jpg");
      }
      
      public static function SaveBitmapPng(param1:DisplayObject, param2:String) : void
      {
         var _loc5_:BitmapData = new BitmapData(742,399,true,0);
         var _loc6_:Matrix = new Matrix();
         _loc6_.tx = 6;
         _loc6_.ty = -65;
         _loc5_.draw(param1,_loc6_);
         var _loc4_:ByteArray = PNGEncoder.encode(_loc5_);
         var _loc3_:FileReference = new FileReference();
         _loc3_.save(_loc4_,param2 + ".png");
      }
   }
}

