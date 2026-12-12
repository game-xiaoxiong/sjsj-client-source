package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class ZhenZhangLiao extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function ZhenZhangLiao()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["ZhenZhangLiaoPanel"] = getDefinitionByName("ZhenZhangLiaoPanel") as Class;
         this.resourceDic["SJ_ZhenZhangLiaoCommit_Mc"] = getDefinitionByName("SJ_ZhenZhangLiaoCommit_Mc") as Class;
         this.resourceDic["SJ_ZhenZhangLiaoExchange_MC"] = getDefinitionByName("SJ_ZhenZhangLiaoExchange_MC") as Class;
         this.resourceDic["SJ_ZhenZhangLiao_Discount"] = getDefinitionByName("SJ_ZhenZhangLiao_Discount") as Class;
      }
   }
}

