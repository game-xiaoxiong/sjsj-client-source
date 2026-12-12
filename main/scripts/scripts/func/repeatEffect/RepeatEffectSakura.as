package func.repeatEffect
{
   import cfg.Global;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class RepeatEffectSakura extends BaseRepeatEffect
   {
      
      public function RepeatEffectSakura()
      {
         super();
         this.loadSwf("KingdomEffectSakura");
      }
      
      override protected function initAfterLoaded() : void
      {
         var _loc1_:BitmapData = Global.g_ResourcesManager.getResForBitmap("Fla_Sakura_Background_Mc") as BitmapData;
         m_topLayer.graphics.beginBitmapFill(_loc1_,null,false);
         m_topLayer.graphics.drawRect(0,0,_loc1_.width,_loc1_.height);
         m_topLayer.graphics.endFill();
         m_createTime = 300;
         m_bitmapArr.push(createBitmap("Fla_Sakura_Petal_Mc"));
      }
      
      private function createBitmap(param1:String) : BitmapData
      {
         var _loc2_:BitmapData = Global.g_ResourcesManager.getResForBitmap(param1);
         var _loc3_:BitmapData = new BitmapData(_loc2_.width + 2,_loc2_.height + 1,true,0);
         _loc3_.copyPixels(_loc2_,new Rectangle(0,0,_loc2_.width,_loc2_.height),new Point(1,1));
         return _loc3_;
      }
      
      override protected function resetRender(param1:RepeatEffectRender) : void
      {
         var _loc3_:Number = Math.random();
         if(_loc3_ < 0.1)
         {
            param1.x = 1000 * _loc3_ * 2;
            param1.y = 0;
         }
         else if(_loc3_ < 0.9)
         {
            param1.x = 1000 * (_loc3_ - 0.1) + 200;
            param1.y = 0;
         }
         else
         {
            param1.x = 1000;
            param1.y = 360 * (_loc3_ - 0.9);
         }
         param1.rotate = Math.random() * 3.141592653589793 * 2;
         var _loc2_:Number = Math.random();
         if(_loc2_ < 0.15)
         {
            param1.speedX = -0.15;
            param1.speedY = 0.075;
            param1.speedRotate = 3.141592653589793 / 1000;
         }
         else
         {
            param1.speedX = -0.035 - Math.random() * 0.005;
            param1.speedY = 0.075;
            if(_loc2_ > 0.65)
            {
               param1.speedRotate = 3.141592653589793 / 3000;
            }
            else
            {
               param1.speedRotate = -0.0010471975511965976;
            }
         }
      }
   }
}

