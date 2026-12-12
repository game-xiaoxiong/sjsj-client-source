package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class Mall_Main_Res extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function Mall_Main_Res()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["MallMainRes_GPNotEnough_Mc"] = getDefinitionByName("MallMainRes_GPNotEnough_Mc") as Class;
         this.resourceDic["MallMainRes_GPDiscount_Mc"] = getDefinitionByName("MallMainRes_GPDiscount_Mc") as Class;
         this.resourceDic["Fla_ChuoChuoGun_Mall"] = getDefinitionByName("Fla_ChuoChuoGun_Mall") as Class;
         this.resourceDic["SJ_Mall_Main_Res"] = getDefinitionByName("SJ_Mall_Main_Res") as Class;
      }
   }
}

