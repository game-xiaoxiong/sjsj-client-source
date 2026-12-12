package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class KingdomTopPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function KingdomTopPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["KingdomTopPanel_New"] = getDefinitionByName("KingdomTopPanel_New") as Class;
         this.resourceDic["KingdomTopPanel_Tip_Mc"] = getDefinitionByName("KingdomTopPanel_Tip_Mc") as Class;
         this.resourceDic["KingdomTopPanel_Exchange"] = getDefinitionByName("KingdomTopPanel_Exchange") as Class;
         this.resourceDic["KingdomTopPanel_RewardPack"] = getDefinitionByName("KingdomTopPanel_RewardPack") as Class;
         this.resourceDic["KingdomTopPanel_Explore"] = getDefinitionByName("KingdomTopPanel_Explore") as Class;
         this.resourceDic["KingdomTopPanel_Lucky"] = getDefinitionByName("KingdomTopPanel_Lucky") as Class;
         this.resourceDic["KingdomTopPanel_DreamDeliver"] = getDefinitionByName("KingdomTopPanel_DreamDeliver") as Class;
         this.resourceDic["KingdomTopPanel_WeddingSnow"] = getDefinitionByName("KingdomTopPanel_WeddingSnow") as Class;
      }
   }
}

