package EvaluatePanel_fla
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol52")]
   public dynamic class Timeline_18 extends MovieClip
   {
      
      public var fla_mcTotalEvaluateHolder:MovieClip;
      
      public function Timeline_18()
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

