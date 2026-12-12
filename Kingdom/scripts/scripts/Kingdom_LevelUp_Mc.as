package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol245")]
   public dynamic class Kingdom_LevelUp_Mc extends MovieClip
   {
      
      public function Kingdom_LevelUp_Mc()
      {
         super();
         addFrameScript(88,this.frame89,118,this.frame119);
      }
      
      internal function frame89() : *
      {
         this.dispatchEvent(new Event("CHANGE"));
      }
      
      internal function frame119() : *
      {
         this.stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

