package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol92")]
   public dynamic class Fla_EvaluateGetItem extends MovieClip
   {
      
      public var fla_mcAll:MovieClip;
      
      public function Fla_EvaluateGetItem()
      {
         super();
         addFrameScript(13,this.frame14);
      }
      
      internal function frame14() : *
      {
         this.stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

