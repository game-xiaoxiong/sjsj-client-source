package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class EvaluatePanel extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function EvaluatePanel()
      {
         super();
         this.resourceDic["Fla_EvaluateGetItem"] = getDefinitionByName("Fla_EvaluateGetItem") as Class;
         this.resourceDic["Fla_EvaluateModeOpen"] = getDefinitionByName("Fla_EvaluateModeOpen") as Class;
         this.resourceDic["Fla_EvaluateEnergyAdd"] = getDefinitionByName("Fla_EvaluateEnergyAdd") as Class;
         this.resourceDic["Fla_EvaluatePanel"] = getDefinitionByName("Fla_EvaluatePanel") as Class;
         this.resourceDic["Fla_EvaluateItem"] = getDefinitionByName("Fla_EvaluateItem") as Class;
         this.resourceDic["Fla_KillingEnemy_Png"] = getDefinitionByName("Fla_KillingEnemy_Png") as Class;
         this.resourceDic["Fla_HurtCount_Png"] = getDefinitionByName("Fla_HurtCount_Png") as Class;
         this.resourceDic["Fla_DeathCount_Png"] = getDefinitionByName("Fla_DeathCount_Png") as Class;
         this.resourceDic["Fla_PassTime_Png"] = getDefinitionByName("Fla_PassTime_Png") as Class;
         this.resourceDic["Fla_MaxHit_Png"] = getDefinitionByName("Fla_MaxHit_Png") as Class;
      }
   }
}

