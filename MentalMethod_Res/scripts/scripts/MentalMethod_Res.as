package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class MentalMethod_Res extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function MentalMethod_Res()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["MentalMethod_Main_Mc"] = getDefinitionByName("MentalMethod_Main_Mc") as Class;
         this.resourceDic["SJ_Compose_Strenthen_Material"] = getDefinitionByName("SJ_Compose_Strenthen_Material") as Class;
         this.resourceDic["SJ_Resolve_WenZhang_Material"] = getDefinitionByName("SJ_Resolve_WenZhang_Material") as Class;
         this.resourceDic["SJ_MentalMethod_SplitIcon"] = getDefinitionByName("SJ_MentalMethod_SplitIcon") as Class;
         this.resourceDic["MentalMethod_Mask_Mc"] = getDefinitionByName("MentalMethod_Mask_Mc") as Class;
      }
   }
}

