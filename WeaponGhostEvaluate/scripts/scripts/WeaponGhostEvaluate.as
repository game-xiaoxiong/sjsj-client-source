package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class WeaponGhostEvaluate extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function WeaponGhostEvaluate()
      {
         super();
         this.resourceDic["SJ_WeaponGhost_Evaluate"] = getDefinitionByName("SJ_WeaponGhost_Evaluate") as Class;
      }
   }
}

