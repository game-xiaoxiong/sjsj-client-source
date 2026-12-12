package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class ExchangePanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function ExchangePanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["ExchangePanel_ThreeToOne"] = getDefinitionByName("ExchangePanel_ThreeToOne") as Class;
         this.resourceDic["SJ_ExchangeHead"] = getDefinitionByName("SJ_ExchangeHead") as Class;
      }
   }
}

