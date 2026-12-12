package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol40")]
   public dynamic class Fla_MallActivity_Movie_GetReward extends MovieClip
   {
      
      public function Fla_MallActivity_Movie_GetReward()
      {
         super();
         addFrameScript(150,this.frame151);
      }
      
      internal function frame151() : *
      {
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

