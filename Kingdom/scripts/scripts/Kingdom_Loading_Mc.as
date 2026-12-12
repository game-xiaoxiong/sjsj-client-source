package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol303")]
   public dynamic class Kingdom_Loading_Mc extends MovieClip
   {
      
      public function Kingdom_Loading_Mc()
      {
         super();
         addFrameScript(105,this.frame106);
      }
      
      internal function frame106() : *
      {
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

