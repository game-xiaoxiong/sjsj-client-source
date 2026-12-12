package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol85")]
   public dynamic class Fla_EvaluateModeOpen extends MovieClip
   {
      
      public var fla_mcAllHolder:MovieClip;
      
      public function Fla_EvaluateModeOpen()
      {
         super();
         addFrameScript(11,this.frame12);
      }
      
      internal function frame12() : *
      {
         this.stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

