package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class HandBookSoulInfoPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function HandBookSoulInfoPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_HandBookSoulInfo_Mc"] = getDefinitionByName("Fla_HandBookSoulInfo_Mc") as Class;
      }
   }
}

