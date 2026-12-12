package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class PrepareFightEvaluateRes extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function PrepareFightEvaluateRes()
      {
         super();
         this.resourceDic["Fla_PrepareFight_Evaluate_Mc"] = getDefinitionByName("Fla_PrepareFight_Evaluate_Mc") as Class;
         this.resourceDic["Fla_Evaluate_Level1_Mc"] = getDefinitionByName("Fla_Evaluate_Level1_Mc") as Class;
         this.resourceDic["Fla_Evaluate_Level3_Mc"] = getDefinitionByName("Fla_Evaluate_Level3_Mc") as Class;
         this.resourceDic["Fla_Evaluate_Level2_Mc"] = getDefinitionByName("Fla_Evaluate_Level2_Mc") as Class;
      }
   }
}

