package data.conquer
{
   public class ConquerData
   {
      
      public var chosedPass:Array;
      
      public var conquerLevel:int;
      
      public var complete:Boolean;
      
      public function ConquerData()
      {
         super();
         this.reset();
      }
      
      public function reset() : void
      {
         chosedPass = [];
         conquerLevel = 1;
         complete = false;
      }
   }
}

