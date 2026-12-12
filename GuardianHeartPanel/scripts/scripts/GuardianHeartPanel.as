package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GuardianHeartPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function GuardianHeartPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_GuardianHeart_Main"] = getDefinitionByName("SJ_GuardianHeart_Main") as Class;
         this.resourceDic["SJ_GuardianHeart_QiYuan"] = getDefinitionByName("SJ_GuardianHeart_QiYuan") as Class;
      }
   }
}

