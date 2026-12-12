package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class ZhouYuActivity extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function ZhouYuActivity()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["ZhouYuActivityPanel"] = getDefinitionByName("ZhouYuActivityPanel") as Class;
         this.resourceDic["SJ_Commit_Mc"] = getDefinitionByName("SJ_Commit_Mc") as Class;
         this.resourceDic["SJ_ZhouYuExchange_MC"] = getDefinitionByName("SJ_ZhouYuExchange_MC") as Class;
         this.resourceDic["SJ_ZhouYuActivity_Discount"] = getDefinitionByName("SJ_ZhouYuActivity_Discount") as Class;
      }
   }
}

