package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol27")]
   public dynamic class DeityWeaponLottery_Animation_1 extends MovieClip
   {
      
      public function DeityWeaponLottery_Animation_1()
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

