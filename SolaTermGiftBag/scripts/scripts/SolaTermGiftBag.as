package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class SolaTermGiftBag extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SolaTermGiftBag()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SolaTermGiftBagPanel"] = getDefinitionByName("SolaTermGiftBagPanel") as Class;
      }
   }
}

