package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class Orbment_QuickBuy extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function Orbment_QuickBuy()
      {
         super();
         this.resourceDic["SJ_Mall_Orbment_QuickBuy"] = getDefinitionByName("SJ_Mall_Orbment_QuickBuy") as Class;
      }
   }
}

