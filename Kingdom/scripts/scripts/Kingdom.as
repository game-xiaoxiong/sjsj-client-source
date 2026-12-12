package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class Kingdom extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function Kingdom()
      {
         super();
         this.resourceDic["Kingdom_Donate_Hint_Mc"] = getDefinitionByName("Kingdom_Donate_Hint_Mc") as Class;
         this.resourceDic["Kingdom_LevelUp_Mc"] = getDefinitionByName("Kingdom_LevelUp_Mc") as Class;
         this.resourceDic["Fla_Kingdom_Mc"] = getDefinitionByName("Fla_Kingdom_Mc") as Class;
         this.resourceDic["Kingdom_Loading_Mc"] = getDefinitionByName("Kingdom_Loading_Mc") as Class;
         this.resourceDic["Kingdom_SuperSugar"] = getDefinitionByName("Kingdom_SuperSugar") as Class;
      }
   }
}

