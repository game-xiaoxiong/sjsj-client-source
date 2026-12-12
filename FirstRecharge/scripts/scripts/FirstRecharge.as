package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class FirstRecharge extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function FirstRecharge()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_FirstRecharge_Mc_Small"] = getDefinitionByName("SJ_FirstRecharge_Mc_Small") as Class;
         this.resourceDic["SJ_FirstRecharge_Mc_Big"] = getDefinitionByName("SJ_FirstRecharge_Mc_Big") as Class;
         this.resourceDic["SJ_FirstRecharge_Mc_Two"] = getDefinitionByName("SJ_FirstRecharge_Mc_Two") as Class;
      }
   }
}

