package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class TeamEvaluatePanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function TeamEvaluatePanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_TeamEvaluatePanel_mc"] = getDefinitionByName("Fla_TeamEvaluatePanel_mc") as Class;
         this.resourceDic["Fla_TeamEvaluate_HurtCount_png"] = getDefinitionByName("Fla_TeamEvaluate_HurtCount_png") as Class;
         this.resourceDic["Fla_TeamEvaluate_PassTime_png"] = getDefinitionByName("Fla_TeamEvaluate_PassTime_png") as Class;
         this.resourceDic["Fla_TeamEvaluate_DoubleHit_Png"] = getDefinitionByName("Fla_TeamEvaluate_DoubleHit_Png") as Class;
         this.resourceDic["Fla_TeamEvaluate_HurtCount_png1"] = getDefinitionByName("Fla_TeamEvaluate_HurtCount_png1") as Class;
         this.resourceDic["Fla_TeamEvaluate_PassTime_png1"] = getDefinitionByName("Fla_TeamEvaluate_PassTime_png1") as Class;
         this.resourceDic["Fla_TeamEvaluate_DoubleHit_Png1"] = getDefinitionByName("Fla_TeamEvaluate_DoubleHit_Png1") as Class;
      }
   }
}

