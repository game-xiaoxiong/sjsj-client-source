package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol258")]
   public dynamic class SJ_KO_ANIMATION extends MovieClip
   {
      
      public function SJ_KO_ANIMATION()
      {
         super();
         addFrameScript(52,this.frame53);
      }
      
      internal function frame53() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

