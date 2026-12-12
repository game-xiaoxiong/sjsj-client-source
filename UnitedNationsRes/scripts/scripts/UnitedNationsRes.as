package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class UnitedNationsRes extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function UnitedNationsRes()
      {
         super();
         this.resourceDic["SJ_UnitedNations_LevelUp"] = getDefinitionByName("SJ_UnitedNations_LevelUp") as Class;
         this.resourceDic["SJ_UnitedNations_Join"] = getDefinitionByName("SJ_UnitedNations_Join") as Class;
         this.resourceDic["SJ_UnitedNations_Res"] = getDefinitionByName("SJ_UnitedNations_Res") as Class;
      }
   }
}

