package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GeneralRanking extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function GeneralRanking()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["GeneralRanking_MainView"] = getDefinitionByName("GeneralRanking_MainView") as Class;
         this.resourceDic["RankingSelectPanel"] = getDefinitionByName("RankingSelectPanel") as Class;
         this.resourceDic["GeneralRanking_MainViewTwo"] = getDefinitionByName("GeneralRanking_MainViewTwo") as Class;
      }
   }
}

