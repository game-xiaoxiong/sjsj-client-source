package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class WeaponGhostSynth extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function WeaponGhostSynth()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_WeaponGhost_Synth"] = getDefinitionByName("SJ_WeaponGhost_Synth") as Class;
      }
   }
}

