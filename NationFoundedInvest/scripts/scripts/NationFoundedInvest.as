package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class NationFoundedInvest extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function NationFoundedInvest()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_NationFound_Invest"] = getDefinitionByName("SJ_NationFound_Invest") as Class;
         this.resourceDic["SJ_Nation_Invest_Confirm"] = getDefinitionByName("SJ_Nation_Invest_Confirm") as Class;
      }
   }
}

