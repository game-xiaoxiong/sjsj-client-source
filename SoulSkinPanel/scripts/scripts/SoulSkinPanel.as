package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class SoulSkinPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulSkinPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_mcSkinPanel"] = getDefinitionByName("Fla_mcSkinPanel") as Class;
      }
   }
}

