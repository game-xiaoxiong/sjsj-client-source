package func.riddleGame.ui
{
   import flash.display.DisplayObjectContainer;
   
   public class RiddleFishFactory
   {
      
      public static const GOLD_FISH:int = 0;
      
      public static const HAPPY_FISH:int = 1;
      
      public static const STUPID_FISH:int = 2;
      
      public static const SHARK_FISH:int = 3;
      
      public function RiddleFishFactory()
      {
         super();
      }
      
      public static function createInstance(param1:int, param2:DisplayObjectContainer) : RiddleFish
      {
         switch(param1)
         {
            case 0:
               return new RiddleGoldFish(param1,param2);
            case 3:
               return new RiddleSharkFish(param1,param2);
            default:
               return new RiddleOtherFish(param1,param2);
         }
      }
   }
}

