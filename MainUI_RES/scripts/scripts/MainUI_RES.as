package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class MainUI_RES extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function MainUI_RES()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_CompeteExp_Mc"] = getDefinitionByName("Fla_CompeteExp_Mc") as Class;
         this.resourceDic["MainUI_mc"] = getDefinitionByName("MainUI_mc") as Class;
         this.resourceDic["SJ_ZhanGui_Main"] = getDefinitionByName("SJ_ZhanGui_Main") as Class;
      }
   }
}

