package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class AdventureAContractPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function AdventureAContractPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_AdventureContract_Main"] = getDefinitionByName("SJ_AdventureContract_Main") as Class;
      }
   }
}

