package ConquerResource_fla
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol15")]
   public dynamic class Timeline_4 extends MovieClip
   {
      
      public var fla_mcSoulHolder:MovieClip;
      
      public function Timeline_4()
      {
         super();
         addFrameScript(10,this.frame11);
      }
      
      internal function frame11() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

