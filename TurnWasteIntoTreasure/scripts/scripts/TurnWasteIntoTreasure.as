package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class TurnWasteIntoTreasure extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function TurnWasteIntoTreasure()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["TurnWasteIntoTreasurePanel"] = getDefinitionByName("TurnWasteIntoTreasurePanel") as Class;
      }
   }
}

