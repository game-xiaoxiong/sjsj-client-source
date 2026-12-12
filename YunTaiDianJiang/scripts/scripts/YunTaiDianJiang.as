package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class YunTaiDianJiang extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function YunTaiDianJiang()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_YunTai_Main"] = getDefinitionByName("SJ_YunTai_Main") as Class;
         this.resourceDic["SJ_YunTai_Lottery"] = getDefinitionByName("SJ_YunTai_Lottery") as Class;
         this.resourceDic["SJ_YunTai_LotteryFive"] = getDefinitionByName("SJ_YunTai_LotteryFive") as Class;
      }
   }
}

