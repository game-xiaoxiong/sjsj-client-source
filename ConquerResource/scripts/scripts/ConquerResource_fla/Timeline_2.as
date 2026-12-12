package ConquerResource_fla
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol12")]
   public dynamic class Timeline_2 extends MovieClip
   {
      
      public var fla_mcTitleHolder:MovieClip;
      
      public function Timeline_2()
      {
         super();
         addFrameScript(3,this.frame4);
      }
      
      internal function frame4() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

