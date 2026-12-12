package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class SoulSealSelectPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulSealSelectPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["MC_SoulSelectPanel"] = getDefinitionByName("MC_SoulSelectPanel") as Class;
      }
   }
}

