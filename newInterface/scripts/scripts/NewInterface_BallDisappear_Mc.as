package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol371")]
   public dynamic class NewInterface_BallDisappear_Mc extends MovieClip
   {
      
      public function NewInterface_BallDisappear_Mc()
      {
         super();
         addFrameScript(41,this.frame42);
      }
      
      internal function frame42() : *
      {
         this.stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

