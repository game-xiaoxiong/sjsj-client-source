package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class SoulStarSplendor extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulStarSplendor()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SoulStarSplendorPanel"] = getDefinitionByName("SoulStarSplendorPanel") as Class;
         this.resourceDic["SoulStarSplendorExchangePanel"] = getDefinitionByName("SoulStarSplendorExchangePanel") as Class;
      }
   }
}

