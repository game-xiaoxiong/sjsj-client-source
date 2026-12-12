package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class BonFireAnswer extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function BonFireAnswer()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["BonFireAnswerPanel"] = getDefinitionByName("BonFireAnswerPanel") as Class;
         this.resourceDic["BonFireToastPanel"] = getDefinitionByName("BonFireToastPanel") as Class;
      }
   }
}

