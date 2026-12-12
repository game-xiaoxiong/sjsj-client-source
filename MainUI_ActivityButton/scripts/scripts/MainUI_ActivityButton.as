package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class MainUI_ActivityButton extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function MainUI_ActivityButton()
      {
         super();
         this.resourceDic["MainUI_ActivityButton_GPActivity"] = getDefinitionByName("MainUI_ActivityButton_GPActivity") as Class;
         this.resourceDic["MainUI_ActivityButton_FreeGod"] = getDefinitionByName("MainUI_ActivityButton_FreeGod") as Class;
         this.resourceDic["MainUI_ActivityButton_Dan"] = getDefinitionByName("MainUI_ActivityButton_Dan") as Class;
         this.resourceDic["MainUI_ActivityButton_MoveToStop"] = getDefinitionByName("MainUI_ActivityButton_MoveToStop") as Class;
         this.resourceDic["MainUI_ActivityButton_NationalDay"] = getDefinitionByName("MainUI_ActivityButton_NationalDay") as Class;
         this.resourceDic["MainUI_ActivityButton_FangZhu"] = getDefinitionByName("MainUI_ActivityButton_FangZhu") as Class;
         this.resourceDic["MainUI_ActivityButton_CatchAGhost"] = getDefinitionByName("MainUI_ActivityButton_CatchAGhost") as Class;
         this.resourceDic["MainUI_ActivityButton_NationalReward"] = getDefinitionByName("MainUI_ActivityButton_NationalReward") as Class;
         this.resourceDic["MainUI_ActivityButton_PumpkinCity"] = getDefinitionByName("MainUI_ActivityButton_PumpkinCity") as Class;
         this.resourceDic["MainUI_ActivityButton_ChouChouWo"] = getDefinitionByName("MainUI_ActivityButton_ChouChouWo") as Class;
         this.resourceDic["MainUI_ActivityButton_GPSuit"] = getDefinitionByName("MainUI_ActivityButton_GPSuit") as Class;
         this.resourceDic["MainUI_ActivityButton_LuXunCosplay"] = getDefinitionByName("MainUI_ActivityButton_LuXunCosplay") as Class;
         this.resourceDic["MainUI_ActivityButton_Food"] = getDefinitionByName("MainUI_ActivityButton_Food") as Class;
         this.resourceDic["MainUI_ActivityButton_TimeLimit"] = getDefinitionByName("MainUI_ActivityButton_TimeLimit") as Class;
         this.resourceDic["MainUI_ActivityButton_Daily"] = getDefinitionByName("MainUI_ActivityButton_Daily") as Class;
         this.resourceDic["MainUI_ActivityButton_Camp"] = getDefinitionByName("MainUI_ActivityButton_Camp") as Class;
         this.resourceDic["MainUI_ActivityButton_DoubleBonus"] = getDefinitionByName("MainUI_ActivityButton_DoubleBonus") as Class;
         this.resourceDic["MainUI_ActivityButton_Suit"] = getDefinitionByName("MainUI_ActivityButton_Suit") as Class;
         this.resourceDic["MainUI_ActivityButton_ShouHu"] = getDefinitionByName("MainUI_ActivityButton_ShouHu") as Class;
         this.resourceDic["MainUI_ActivityButton_Ghost"] = getDefinitionByName("MainUI_ActivityButton_Ghost") as Class;
         this.resourceDic["MainUI_ActivityButton_Weixin"] = getDefinitionByName("MainUI_ActivityButton_Weixin") as Class;
         this.resourceDic["MainUI_ActivityButton_SoulLevelUp"] = getDefinitionByName("MainUI_ActivityButton_SoulLevelUp") as Class;
         this.resourceDic["MainUI_ActivityButton_Catchcat"] = getDefinitionByName("MainUI_ActivityButton_Catchcat") as Class;
         this.resourceDic["MainUI_ActivityButton_Traveler"] = getDefinitionByName("MainUI_ActivityButton_Traveler") as Class;
         this.resourceDic["MainUI_ActivityButton_HuodouExchange"] = getDefinitionByName("MainUI_ActivityButton_HuodouExchange") as Class;
      }
   }
}

