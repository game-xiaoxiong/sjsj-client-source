package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class KingdomStuff extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function KingdomStuff()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["KingdomStuff_MieMieYear"] = getDefinitionByName("KingdomStuff_MieMieYear") as Class;
         this.resourceDic["KingdomStuff_ChiBi"] = getDefinitionByName("KingdomStuff_ChiBi") as Class;
         this.resourceDic["KingdomStuff_Animation_WorldAttack"] = getDefinitionByName("KingdomStuff_Animation_WorldAttack") as Class;
         this.resourceDic["KingdomStuff_HorseFight"] = getDefinitionByName("KingdomStuff_HorseFight") as Class;
         this.resourceDic["KingdomStuff_AnimalCamp"] = getDefinitionByName("KingdomStuff_AnimalCamp") as Class;
         this.resourceDic["KingdomStuff_PlantTree_Star"] = getDefinitionByName("KingdomStuff_PlantTree_Star") as Class;
         this.resourceDic["KingdomStuff_PlantTree_Gp"] = getDefinitionByName("KingdomStuff_PlantTree_Gp") as Class;
         this.resourceDic["KingdomStuff_PlantTree_Power"] = getDefinitionByName("KingdomStuff_PlantTree_Power") as Class;
         this.resourceDic["KingdomStuff_ArenaNew_Mc"] = getDefinitionByName("KingdomStuff_ArenaNew_Mc") as Class;
         this.resourceDic["KingdomStuff_Mobile_Mc"] = getDefinitionByName("KingdomStuff_Mobile_Mc") as Class;
         this.resourceDic["KingdomStuff_DrigBottle_Mc"] = getDefinitionByName("KingdomStuff_DrigBottle_Mc") as Class;
      }
   }
}

