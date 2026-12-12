package TeamEvaluatePanel_fla
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol70")]
   public dynamic class MVP_10 extends MovieClip
   {
      
      public var fla_mcEvaluateHolder:MovieClip;
      
      public function MVP_10()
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

