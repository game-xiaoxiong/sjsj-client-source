package RewardPanel_fla
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol85")]
   public dynamic class Timeline_13 extends MovieClip
   {
      
      public var fla_mcCardBack:MovieClip;
      
      public function Timeline_13()
      {
         super();
         addFrameScript(9,this.frame10);
      }
      
      internal function frame10() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

