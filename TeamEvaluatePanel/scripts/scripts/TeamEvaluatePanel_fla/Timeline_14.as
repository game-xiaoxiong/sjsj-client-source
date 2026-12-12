package TeamEvaluatePanel_fla
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol91")]
   public dynamic class Timeline_14 extends MovieClip
   {
      
      public var fla_mcEvaluateHolder:MovieClip;
      
      public function Timeline_14()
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

