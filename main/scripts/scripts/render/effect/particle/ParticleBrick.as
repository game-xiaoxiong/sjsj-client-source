package render.effect.particle
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   
   public class ParticleBrick extends Bitmap
   {
      
      private static var matrix:Matrix = new Matrix();
      
      public var m_speedX:Number;
      
      public var m_speedY:Number;
      
      public var m_floorY:Number;
      
      private var m_orgWidth:int;
      
      private var m_orgHeight:int;
      
      public function ParticleBrick()
      {
         super();
      }
      
      override public function set bitmapData(param1:BitmapData) : void
      {
         if(param1 == null)
         {
            super.bitmapData = param1;
            return;
         }
         try
         {
            m_orgWidth = param1.width;
            m_orgHeight = param1.height;
            matrix.identity();
            matrix.translate(m_orgWidth * -0.5,m_orgHeight * -0.5);
            super.bitmapData = param1;
            transform.matrix = matrix;
         }
         catch(e:Error)
         {
            trace("error");
         }
      }
   }
}

