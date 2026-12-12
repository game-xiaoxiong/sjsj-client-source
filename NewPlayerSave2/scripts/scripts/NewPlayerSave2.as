package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class NewPlayerSave2 extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function NewPlayerSave2()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_NewPlayer2_Main"] = getDefinitionByName("SJ_NewPlayer2_Main") as Class;
         this.resourceDic["SJ_NewPlayer_Item"] = getDefinitionByName("SJ_NewPlayer_Item") as Class;
         this.resourceDic["SJ_NewPlayer_LvItem"] = getDefinitionByName("SJ_NewPlayer_LvItem") as Class;
         this.resourceDic["SJ_NewPlayerSave_Lottery"] = getDefinitionByName("SJ_NewPlayerSave_Lottery") as Class;
         this.resourceDic["SJ_NewPlayerSave_LotteryFive"] = getDefinitionByName("SJ_NewPlayerSave_LotteryFive") as Class;
      }
   }
}

