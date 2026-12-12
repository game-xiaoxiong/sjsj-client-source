package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol45")]
   public dynamic class FlaConquerKillingAnimation extends MovieClip
   {
      
      public var fla_mcSoulHead:MovieClip;
      
      public function FlaConquerKillingAnimation()
      {
         super();
         addFrameScript(57,this.frame58);
      }
      
      internal function frame58() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

