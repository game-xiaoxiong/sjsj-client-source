package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class MieMieYearRedBag extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function MieMieYearRedBag()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["MieMieYearRegBagOK"] = getDefinitionByName("MieMieYearRegBagOK") as Class;
         this.resourceDic["MieMieYearRedBagRecord"] = getDefinitionByName("MieMieYearRedBagRecord") as Class;
         this.resourceDic["MieMieYearRegBagHang"] = getDefinitionByName("MieMieYearRegBagHang") as Class;
      }
   }
}

