package func.kingdom.donateRank
{
   import animation.RandomMovingMc;
   import flash.display.MovieClip;
   import flash.geom.Point;
   
   public class LiubeiMovingItem extends RandomMovingMc
   {
      
      public function LiubeiMovingItem(param1:MovieClip)
      {
         super(param1);
         var _loc2_:Array = [[new Point(821,116),new Point(912,182),new Point(796,249),new Point(829,212)],[new Point(431,416),new Point(352,424),new Point(476,362),new Point(468,406)]];
         this.setPointArr(_loc2_);
         this.setStopTime(0);
      }
   }
}

