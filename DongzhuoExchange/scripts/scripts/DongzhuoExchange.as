package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class DongzhuoExchange extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function DongzhuoExchange()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_Dongzhuo_Exchange"] = getDefinitionByName("SJ_Dongzhuo_Exchange") as Class;
         this.resourceDic["DailyQuestioningPanel"] = getDefinitionByName("DailyQuestioningPanel") as Class;
      }
   }
}

