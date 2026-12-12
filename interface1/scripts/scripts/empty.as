package
{
   import flash.display.BitmapData;
   
   [Embed(source="/_assets/25_empty.png")]
   public dynamic class empty extends BitmapData
   {
      
      public function empty(param1:int = 10, param2:int = 10)
      {
         super(param1,param2);
      }
   }
}

