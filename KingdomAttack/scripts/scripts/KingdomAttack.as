package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class KingdomAttack extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function KingdomAttack()
      {
         super();
         this.resourceDic["KingdomAttack_Animation_lose"] = getDefinitionByName("KingdomAttack_Animation_lose") as Class;
         this.resourceDic["KingdomAttack_Animation_Win"] = getDefinitionByName("KingdomAttack_Animation_Win") as Class;
         this.resourceDic["KingdomAttack_Animation_VS"] = getDefinitionByName("KingdomAttack_Animation_VS") as Class;
         this.resourceDic["KingdomAttack_Animation_Search"] = getDefinitionByName("KingdomAttack_Animation_Search") as Class;
         this.resourceDic["KingdomAttack_Mc_ResTip"] = getDefinitionByName("KingdomAttack_Mc_ResTip") as Class;
         this.resourceDic["KingdomAttack_Animation_Fight"] = getDefinitionByName("KingdomAttack_Animation_Fight") as Class;
         this.resourceDic["KingdomAttack_MainView"] = getDefinitionByName("KingdomAttack_MainView") as Class;
         this.resourceDic["KingdomAttack_Mc_Progress"] = getDefinitionByName("KingdomAttack_Mc_Progress") as Class;
         this.resourceDic["KingdomAttack_Mc_Result"] = getDefinitionByName("KingdomAttack_Mc_Result") as Class;
         this.resourceDic["KingdomAttack_Mc_Report"] = getDefinitionByName("KingdomAttack_Mc_Report") as Class;
         this.resourceDic["KingdomAttack_Bmp_Tip"] = getDefinitionByName("KingdomAttack_Bmp_Tip") as Class;
      }
   }
}

