package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol81")]
   public dynamic class DeityWeaponLottery_Animation_2 extends MovieClip
   {
      
      public function DeityWeaponLottery_Animation_2()
      {
         super();
         addFrameScript(38,this.frame39);
      }
      
      internal function frame39() : *
      {
         this.stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

