package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class SoulInfoSubPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulInfoSubPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SoulInfoSubPanel_Weapon"] = getDefinitionByName("SoulInfoSubPanel_Weapon") as Class;
         this.resourceDic["SoulInfoPanel_StarTween_Mc"] = getDefinitionByName("SoulInfoPanel_StarTween_Mc") as Class;
      }
   }
}

