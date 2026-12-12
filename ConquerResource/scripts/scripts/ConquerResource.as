package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#999999",frameRate="30")]
   public class ConquerResource extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function ConquerResource()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["ConquerResource_ChoosePanel_Mc"] = getDefinitionByName("ConquerResource_ChoosePanel_Mc") as Class;
         this.resourceDic["FlaConquerBackGround"] = getDefinitionByName("FlaConquerBackGround") as Class;
         this.resourceDic["FlaConquerKillingAnimation"] = getDefinitionByName("FlaConquerKillingAnimation") as Class;
         this.resourceDic["FlaConquerSoulItemAnimation"] = getDefinitionByName("FlaConquerSoulItemAnimation") as Class;
         this.resourceDic["FlaConquerSoulItemGray"] = getDefinitionByName("FlaConquerSoulItemGray") as Class;
         this.resourceDic["FlaConquerSoulItemNormal"] = getDefinitionByName("FlaConquerSoulItemNormal") as Class;
         this.resourceDic["FlaConquerSoulItemKilled"] = getDefinitionByName("FlaConquerSoulItemKilled") as Class;
         this.resourceDic["FlaConqueSecondBattle_Png"] = getDefinitionByName("FlaConqueSecondBattle_Png") as Class;
         this.resourceDic["FlaConqueFifthBattle_Png"] = getDefinitionByName("FlaConqueFifthBattle_Png") as Class;
         this.resourceDic["FlaConqueFourthBattle_Png"] = getDefinitionByName("FlaConqueFourthBattle_Png") as Class;
         this.resourceDic["Fla_ConquerBackground_Png"] = getDefinitionByName("Fla_ConquerBackground_Png") as Class;
         this.resourceDic["Fla_WeakBackground_Png"] = getDefinitionByName("Fla_WeakBackground_Png") as Class;
         this.resourceDic["FlaConqueFirstBattle_Png"] = getDefinitionByName("FlaConqueFirstBattle_Png") as Class;
         this.resourceDic["FlaConqueThirdBattle_Png"] = getDefinitionByName("FlaConqueThirdBattle_Png") as Class;
      }
   }
}

