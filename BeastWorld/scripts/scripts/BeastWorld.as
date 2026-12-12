package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="500",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class BeastWorld extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function BeastWorld()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["BeastWorldPanel"] = getDefinitionByName("BeastWorldPanel") as Class;
         this.resourceDic["BeastActivityPanel"] = getDefinitionByName("BeastActivityPanel") as Class;
      }
   }
}

