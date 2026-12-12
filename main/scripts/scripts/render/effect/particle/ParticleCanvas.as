package render.effect.particle
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class ParticleCanvas extends Bitmap
   {
      
      public var m_yspeed:Number = 0;
      
      public var m_xspeed:Number = 0;
      
      public var m_floorY:Number = 0;
      
      public var m_index:int;
      
      public function ParticleCanvas(param1:int, param2:int, param3:int, param4:int, param5:BitmapData)
      {
         super();
         var _loc6_:BitmapData = new BitmapData(param3,param4,true,0);
         _loc6_.copyPixels(param5,new Rectangle(param1,param2,param3,param4),new Point(0,0));
         bitmapData = _loc6_;
      }
      
      public function destroy() : void
      {
         bitmapData.dispose();
         bitmapData = null;
      }
   }
}

