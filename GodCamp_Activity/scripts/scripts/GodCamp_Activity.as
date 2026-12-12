package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class GodCamp_Activity extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function GodCamp_Activity()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_GodCamp_Activity_2v2"] = getDefinitionByName("SJ_GodCamp_Activity_2v2") as Class;
         this.resourceDic["SJ_GodCamp_Activity_3v3"] = getDefinitionByName("SJ_GodCamp_Activity_3v3") as Class;
         this.resourceDic["SJ_GodCamp_Activity_Bless"] = getDefinitionByName("SJ_GodCamp_Activity_Bless") as Class;
         this.resourceDic["SJ_GodCamp_Activity_none"] = getDefinitionByName("SJ_GodCamp_Activity_none") as Class;
         this.resourceDic["SJ_GodCamp_Activity_MentalMethod"] = getDefinitionByName("SJ_GodCamp_Activity_MentalMethod") as Class;
         this.resourceDic["SJ_GodCamp_Activity_Military"] = getDefinitionByName("SJ_GodCamp_Activity_Military") as Class;
         this.resourceDic["SJ_GodCamp_Activity_Pass"] = getDefinitionByName("SJ_GodCamp_Activity_Pass") as Class;
         this.resourceDic["SJ_GodCamp_Activity_Auction"] = getDefinitionByName("SJ_GodCamp_Activity_Auction") as Class;
      }
   }
}

