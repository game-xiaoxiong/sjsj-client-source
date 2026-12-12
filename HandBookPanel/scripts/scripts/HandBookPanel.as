package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class HandBookPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function HandBookPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_HandBookPanel_Mc"] = getDefinitionByName("Fla_HandBookPanel_Mc") as Class;
         this.resourceDic["Fla_ChooseShowSoul_Mc"] = getDefinitionByName("Fla_ChooseShowSoul_Mc") as Class;
         this.resourceDic["Fla_OneSoul_Mc"] = getDefinitionByName("Fla_OneSoul_Mc") as Class;
         this.resourceDic["Fla_SoulSectList_MC"] = getDefinitionByName("Fla_SoulSectList_MC") as Class;
         this.resourceDic["Fla_SoulSectInfo_MC"] = getDefinitionByName("Fla_SoulSectInfo_MC") as Class;
         this.resourceDic["Fla_WindCloudRecord_MC"] = getDefinitionByName("Fla_WindCloudRecord_MC") as Class;
         this.resourceDic["SJ_WindCloudReward_Render"] = getDefinitionByName("SJ_WindCloudReward_Render") as Class;
      }
   }
}

