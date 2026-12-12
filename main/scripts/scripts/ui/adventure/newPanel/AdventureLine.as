package ui.adventure.newPanel
{
   import flash.display.Shape;
   import flash.geom.Point;
   
   public class AdventureLine extends Shape
   {
      
      private static const LINE_LENGTH:int = 10;
      
      private static const LINE_WIDTH:int = 8;
      
      public function AdventureLine()
      {
         super();
      }
      
      public function drawLine(param1:Point, param2:Point) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Number = param2.x - param1.x;
         var _loc6_:Number = param2.y - param1.y;
         var _loc3_:Number = Math.sqrt(Math.pow(_loc4_,2) + Math.pow(_loc6_,2));
         var _loc9_:int = Math.ceil(_loc3_ / (10 + 8 / 2));
         if(_loc9_ == 0)
         {
            return;
         }
         var _loc10_:Number = _loc4_ / _loc9_;
         var _loc7_:Number = _loc6_ / _loc9_;
         var _loc8_:Number = 10 / _loc3_ * _loc4_;
         var _loc11_:Number = 10 / _loc3_ * _loc6_;
         this.graphics.lineStyle(8,16777215,0.8);
         _loc5_ = 0;
         while(_loc5_ < _loc9_)
         {
            if(_loc5_ % 2 != 0)
            {
               this.graphics.moveTo(param1.x + _loc5_ * _loc10_,param1.y + _loc5_ * _loc7_);
               this.graphics.lineTo(param1.x + _loc5_ * _loc10_ + _loc8_,param1.y + _loc5_ * _loc7_ + _loc11_);
            }
            _loc5_++;
         }
      }
   }
}

