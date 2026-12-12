package utils
{
   public class RandomBySeed
   {
      
      private const MAX_RATIO:Number = 2.3283064370807974e-10;
      
      private var r:uint;
      
      public function RandomBySeed(param1:uint)
      {
         super();
         r = param1;
      }
      
      public function getNext() : Number
      {
         r ^= r << 21;
         r ^= r >>> 35;
         r ^= r << 4;
         return r * 2.3283064370807974e-10;
      }
      
      public function getRandomInRange(param1:int, param2:int) : int
      {
         return Math.floor((getNext() - 0) * (param2 - param1 + 1)) + param1;
      }
   }
}

