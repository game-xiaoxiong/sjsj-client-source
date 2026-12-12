package TeamEvaluatePanel_fla
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol108")]
   public dynamic class Timeline_16 extends MovieClip
   {
      
      public var fla_mcTotalEvaluateHolder:MovieClip;
      
      public function Timeline_16()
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

