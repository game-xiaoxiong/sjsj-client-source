package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class TravelerWashPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function TravelerWashPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["MC_WashPanel"] = getDefinitionByName("MC_WashPanel") as Class;
      }
   }
}

