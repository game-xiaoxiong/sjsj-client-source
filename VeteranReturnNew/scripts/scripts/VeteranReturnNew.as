package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class VeteranReturnNew extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function VeteranReturnNew()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_VeteranReturnNew_Main"] = getDefinitionByName("SJ_VeteranReturnNew_Main") as Class;
         this.resourceDic["SJ_VeteranReturnNew_SignItem"] = getDefinitionByName("SJ_VeteranReturnNew_SignItem") as Class;
         this.resourceDic["SJ_VeteranReturnNew_JiJingItem"] = getDefinitionByName("SJ_VeteranReturnNew_JiJingItem") as Class;
         this.resourceDic["SJ_VeteranReturnNew_YangChengItem"] = getDefinitionByName("SJ_VeteranReturnNew_YangChengItem") as Class;
      }
   }
}

