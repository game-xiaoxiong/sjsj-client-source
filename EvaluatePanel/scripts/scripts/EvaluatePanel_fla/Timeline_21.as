package EvaluatePanel_fla
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol23")]
   public dynamic class Timeline_21 extends MovieClip
   {
      
      public var fla_mcEvaluateHolder:MovieClip;
      
      public function Timeline_21()
      {
         super();
         addFrameScript(13,this.frame14);
      }
      
      internal function frame14() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

