package RewardPanel_fla
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol86")]
   public dynamic class Timeline_15 extends MovieClip
   {
      
      public function Timeline_15()
      {
         super();
         addFrameScript(18,this.frame19);
      }
      
      internal function frame19() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

