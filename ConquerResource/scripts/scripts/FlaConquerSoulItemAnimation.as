package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol56")]
   public dynamic class FlaConquerSoulItemAnimation extends MovieClip
   {
      
      public var fla_mcSoulHeadHolder:MovieClip;
      
      public function FlaConquerSoulItemAnimation()
      {
         super();
         addFrameScript(1,this.frame2,7,this.frame8,9,this.frame10,11,this.frame12,15,this.frame16,19,this.frame20);
      }
      
      internal function frame2() : *
      {
         stop();
      }
      
      internal function frame8() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
      
      internal function frame10() : *
      {
         stop();
      }
      
      internal function frame12() : *
      {
         stop();
      }
      
      internal function frame16() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
      
      internal function frame20() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

