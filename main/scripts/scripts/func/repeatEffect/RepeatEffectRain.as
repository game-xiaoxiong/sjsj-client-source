package func.repeatEffect
{
   import cfg.Global;
   import flash.display.BitmapData;
   import flash.display.Shape;
   
   public class RepeatEffectRain extends BaseRepeatEffect
   {
      
      private var m_lastMouseX:int = 2147483647;
      
      public function RepeatEffectRain()
      {
         super();
         m_createTime = 20;
         m_bottomLayer.graphics.beginFill(0,0.3);
         m_bottomLayer.graphics.drawRect(0,0,1000,560);
         m_bottomLayer.graphics.endFill();
         m_bitmapArr.push(createBitmap());
         m_isComplete = true;
      }
      
      private function createBitmap() : BitmapData
      {
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginFill(11184810,1);
         _loc1_.graphics.drawRect(2,2,1,20);
         _loc1_.graphics.endFill();
         var _loc2_:BitmapData = new BitmapData(5,24,true,0);
         _loc2_.draw(_loc1_);
         return _loc2_;
      }
      
      override protected function resetRender(param1:RepeatEffectRender) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = int(Global.g_SceneManager.mouseX);
         if(m_lastMouseX == 2147483647)
         {
            m_lastMouseX = _loc4_;
         }
         else
         {
            _loc5_ = _loc4_ - m_lastMouseX > 1000 ? 1000 : _loc4_ - m_lastMouseX;
            m_lastMouseX = _loc4_;
            _loc3_ = _loc5_ / 1000 * 30;
         }
         param1.x = Math.random() * 1000;
         param1.y = 0;
         var _loc2_:Number = (Math.random() - 0.5) * 3.141592653589793 / 30;
         param1.rotate = _loc2_;
         param1.speedX = Math.sin(_loc2_) / 3;
         param1.speedY = Math.cos(_loc2_) / 2;
         _loc2_ = Math.random() * 20;
         if(_loc2_ < 4)
         {
            param1.scaleX = 1.2;
            param1.scaleY = 1.5;
         }
         else if(_loc2_ < 10)
         {
            param1.scaleX = Math.random() * 0.2 + 1;
            param1.scaleY = Math.random() * 0.5 + 1;
         }
         else
         {
            param1.scaleX = 1;
            param1.scaleY = 1;
         }
      }
   }
}

