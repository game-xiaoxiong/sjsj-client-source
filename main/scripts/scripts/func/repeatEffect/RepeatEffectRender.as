package func.repeatEffect
{
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.geom.Matrix;
   
   public class RepeatEffectRender
   {
      
      protected var m_bitmapData:BitmapData;
      
      protected var m_graphics:Graphics;
      
      protected var m_drawMatrix:Matrix;
      
      protected var m_radius:Number;
      
      protected var m_scaleX:Number = 1;
      
      protected var m_scaleY:Number = 1;
      
      protected var m_bitmapX:Number = 0;
      
      protected var m_bitmapY:Number = 0;
      
      protected var m_bitmapRotate:Number = 0;
      
      protected var m_dropSpeedX:Number = 0;
      
      protected var m_dropSpeedY:Number = 0;
      
      protected var m_rotateSpeed:Number = 0;
      
      protected var m_vibrateX:Number = 0;
      
      protected var m_vibrateY:Number = 0;
      
      protected var m_vibrateTime:Number = 0;
      
      protected var m_counter:int;
      
      protected var m_bitmapType:int;
      
      public function RepeatEffectRender(param1:BitmapData, param2:int, param3:Graphics)
      {
         super();
         m_bitmapData = param1;
         m_bitmapType = param2;
         m_graphics = param3;
         m_drawMatrix = new Matrix();
         m_radius = Math.sqrt(Math.pow(m_bitmapData.width,2) + Math.pow(m_bitmapData.height,2));
      }
      
      public function get bitmapType() : int
      {
         return m_bitmapType;
      }
      
      public function render(param1:int) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         m_bitmapX += m_dropSpeedX * param1;
         m_bitmapY += m_dropSpeedY * param1;
         m_bitmapRotate += m_rotateSpeed * param1;
         if(m_bitmapRotate > 3.141592653589793)
         {
            m_bitmapRotate -= 2 * 3.141592653589793;
         }
         else if(m_bitmapRotate < -3.141592653589793)
         {
            m_bitmapRotate += 2 * 3.141592653589793;
         }
         if(m_vibrateTime > 0)
         {
            m_counter += param1;
            if(m_counter > 3.141592653589793 * 2)
            {
               m_counter -= 3.141592653589793 * 2;
            }
            _loc3_ = m_bitmapX + m_vibrateX * Math.sin(3.141592653589793 * 2 * m_counter / m_vibrateTime);
            _loc2_ = m_bitmapY + m_vibrateY * Math.sin(3.141592653589793 * 2 * m_counter / m_vibrateTime);
         }
         else
         {
            _loc3_ = m_bitmapX;
            _loc2_ = m_bitmapY;
         }
         m_drawMatrix.identity();
         m_drawMatrix.translate(-m_bitmapData.width / 2,-m_bitmapData.height / 2);
         m_drawMatrix.rotate(m_bitmapRotate);
         m_drawMatrix.scale(m_scaleX,m_scaleY);
         m_drawMatrix.translate(_loc3_,_loc2_);
         m_graphics.beginBitmapFill(m_bitmapData,m_drawMatrix,false,true);
         m_graphics.drawCircle(_loc3_,_loc2_,m_radius);
         m_graphics.endFill();
      }
      
      public function shouldRecicle() : Boolean
      {
         if(m_bitmapX < 0 || m_bitmapY > 1000 - 100)
         {
            return true;
         }
         if(m_bitmapY > 560)
         {
            return true;
         }
         return false;
      }
      
      public function resetCounter() : void
      {
         m_counter = 0;
      }
      
      public function set x(param1:Number) : void
      {
         m_bitmapX = param1;
      }
      
      public function set y(param1:Number) : void
      {
         m_bitmapY = param1;
      }
      
      public function set rotate(param1:Number) : void
      {
         m_bitmapRotate = param1;
      }
      
      public function set speedX(param1:Number) : void
      {
         m_dropSpeedX = param1;
      }
      
      public function set speedY(param1:Number) : void
      {
         m_dropSpeedY = param1;
      }
      
      public function set speedRotate(param1:Number) : void
      {
         m_rotateSpeed = param1;
      }
      
      public function set scaleX(param1:Number) : void
      {
         m_scaleX = param1;
      }
      
      public function set scaleY(param1:Number) : void
      {
         m_scaleY = param1;
      }
      
      public function set vibrateX(param1:Number) : void
      {
         m_vibrateX = param1;
      }
      
      public function set vibrateY(param1:Number) : void
      {
         m_vibrateY = param1;
      }
      
      public function set vibrateTime(param1:Number) : void
      {
         m_vibrateTime = param1;
      }
   }
}

