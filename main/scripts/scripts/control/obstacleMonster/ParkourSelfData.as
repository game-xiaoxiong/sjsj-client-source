package control.obstacleMonster
{
   public class ParkourSelfData
   {
      
      public var HP:int;
      
      public var noHurtTime:int;
      
      public function ParkourSelfData()
      {
         super();
      }
      
      public function reset() : void
      {
         HP = 4;
         noHurtTime = 0;
      }
   }
}

