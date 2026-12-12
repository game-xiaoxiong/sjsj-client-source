package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol16")]
   public dynamic class Kingdom_Loading_Mc extends MovieClip
   {
      
      public function Kingdom_Loading_Mc()
      {
         super();
         addFrameScript(89,this.frame90);
      }
      
      internal function frame90() : *
      {
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

