package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class CompeteAnimation extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function CompeteAnimation()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_CompeteFinal_mc"] = getDefinitionByName("Fla_CompeteFinal_mc") as Class;
         this.resourceDic["Fla_CompeteGo_mc"] = getDefinitionByName("Fla_CompeteGo_mc") as Class;
         this.resourceDic["Fla_CompetePerfect_mc"] = getDefinitionByName("Fla_CompetePerfect_mc") as Class;
         this.resourceDic["Fla_CompeteRoundAnimation_mc"] = getDefinitionByName("Fla_CompeteRoundAnimation_mc") as Class;
         this.resourceDic["Fla_CompeteEvaluatePanel"] = getDefinitionByName("Fla_CompeteEvaluatePanel") as Class;
         this.resourceDic["Fla_Compete2v2_EvaluatePanel"] = getDefinitionByName("Fla_Compete2v2_EvaluatePanel") as Class;
         this.resourceDic["Fla_Compete3v3_EvaluatePanel"] = getDefinitionByName("Fla_Compete3v3_EvaluatePanel") as Class;
         this.resourceDic["Fla_CompeteDraw_mc"] = getDefinitionByName("Fla_CompeteDraw_mc") as Class;
         this.resourceDic["Fla_CompeteWin_mc"] = getDefinitionByName("Fla_CompeteWin_mc") as Class;
         this.resourceDic["Fla_CompeteLose_mc"] = getDefinitionByName("Fla_CompeteLose_mc") as Class;
         this.resourceDic["Fla_CompeteTimeOut_mc"] = getDefinitionByName("Fla_CompeteTimeOut_mc") as Class;
         this.resourceDic["Fla_CompeteCountBack_mc"] = getDefinitionByName("Fla_CompeteCountBack_mc") as Class;
         this.resourceDic["CompeteAnimation_PKIcon_FirstBlood_Png"] = getDefinitionByName("CompeteAnimation_PKIcon_FirstBlood_Png") as Class;
         this.resourceDic["CompeteAnimation_PKIcon_Kill2_Png"] = getDefinitionByName("CompeteAnimation_PKIcon_Kill2_Png") as Class;
         this.resourceDic["CompeteAnimation_PKIcon_Kill3_Png"] = getDefinitionByName("CompeteAnimation_PKIcon_Kill3_Png") as Class;
         this.resourceDic["CompeteAnimation_PKIcon_Kill4_Png"] = getDefinitionByName("CompeteAnimation_PKIcon_Kill4_Png") as Class;
         this.resourceDic["CompeteAnimation_PKIcon_Kill5_Png"] = getDefinitionByName("CompeteAnimation_PKIcon_Kill5_Png") as Class;
         this.resourceDic["CompeteAnimation_PKIcon_Undead_Png"] = getDefinitionByName("CompeteAnimation_PKIcon_Undead_Png") as Class;
      }
   }
}

