package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class PKKingEvaluateUI extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function PKKingEvaluateUI()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_PKKingEvaluate_MainUI"] = getDefinitionByName("SJ_PKKingEvaluate_MainUI") as Class;
         this.resourceDic["PKKingEvaluateUI_Cert1"] = getDefinitionByName("PKKingEvaluateUI_Cert1") as Class;
         this.resourceDic["PKKingEvaluateUI_Cert2"] = getDefinitionByName("PKKingEvaluateUI_Cert2") as Class;
         this.resourceDic["PKKingEvaluateUI_Cert3"] = getDefinitionByName("PKKingEvaluateUI_Cert3") as Class;
         this.resourceDic["PKKingEvaluateUI_Cert4"] = getDefinitionByName("PKKingEvaluateUI_Cert4") as Class;
         this.resourceDic["PKKingEvaluateUI_Cert5"] = getDefinitionByName("PKKingEvaluateUI_Cert5") as Class;
         this.resourceDic["PKKingEvaluateUI_Cert6"] = getDefinitionByName("PKKingEvaluateUI_Cert6") as Class;
         this.resourceDic["PKKingEvaluateUI_Cert7"] = getDefinitionByName("PKKingEvaluateUI_Cert7") as Class;
         this.resourceDic["PKKingEvaluateUI_Cert8"] = getDefinitionByName("PKKingEvaluateUI_Cert8") as Class;
         this.resourceDic["PKKingEvaluateUI_Cert9"] = getDefinitionByName("PKKingEvaluateUI_Cert9") as Class;
         this.resourceDic["PKKingEvaluateUI_Cert10"] = getDefinitionByName("PKKingEvaluateUI_Cert10") as Class;
         this.resourceDic["PKKingEvaluateUI_Cert11"] = getDefinitionByName("PKKingEvaluateUI_Cert11") as Class;
         this.resourceDic["PKKingEvaluateUI_Cert12"] = getDefinitionByName("PKKingEvaluateUI_Cert12") as Class;
      }
   }
}

