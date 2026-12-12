package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol415")]
   public dynamic class SJ_KILL_ONE_ANIMATION extends MovieClip
   {
      
      public function SJ_KILL_ONE_ANIMATION()
      {
         super();
         addFrameScript(66,this.frame67);
      }
      
      internal function frame67() : *
      {
         this.stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

