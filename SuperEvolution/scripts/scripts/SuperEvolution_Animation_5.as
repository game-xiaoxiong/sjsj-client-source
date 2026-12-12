package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol106")]
   public dynamic class SuperEvolution_Animation_5 extends MovieClip
   {
      
      public function SuperEvolution_Animation_5()
      {
         super();
         addFrameScript(84,this.frame85);
      }
      
      internal function frame85() : *
      {
         this.stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

