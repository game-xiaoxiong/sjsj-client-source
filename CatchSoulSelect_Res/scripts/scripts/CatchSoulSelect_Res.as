package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class CatchSoulSelect_Res extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function CatchSoulSelect_Res()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["tutorial_fla.iceFX_117"] = getDefinitionByName("tutorial_fla.iceFX_117") as Class;
         this.resourceDic["SJ_SoulPalace_SoulPanel"] = getDefinitionByName("SJ_SoulPalace_SoulPanel") as Class;
         this.resourceDic["tutorial_fla.iceFX_116"] = getDefinitionByName("tutorial_fla.iceFX_116") as Class;
         this.resourceDic["SJ_No_Wine"] = getDefinitionByName("SJ_No_Wine") as Class;
         this.resourceDic["SJ_No_Token"] = getDefinitionByName("SJ_No_Token") as Class;
         this.resourceDic["SJ_SoulPalace_SoulSelect"] = getDefinitionByName("SJ_SoulPalace_SoulSelect") as Class;
         this.resourceDic["SJ_CatchSoul_WineIcon22024"] = getDefinitionByName("SJ_CatchSoul_WineIcon22024") as Class;
         this.resourceDic["SJ_CatchSoul_WineIcon22002"] = getDefinitionByName("SJ_CatchSoul_WineIcon22002") as Class;
         this.resourceDic["SJ_Traveler_Hint"] = getDefinitionByName("SJ_Traveler_Hint") as Class;
         this.resourceDic["SJ_CatchSoul_WineIcon22001"] = getDefinitionByName("SJ_CatchSoul_WineIcon22001") as Class;
         this.resourceDic["SJ_CatchSoul_WineIcon22003"] = getDefinitionByName("SJ_CatchSoul_WineIcon22003") as Class;
         this.resourceDic["SJ_CatchSoul_WineIcon22004"] = getDefinitionByName("SJ_CatchSoul_WineIcon22004") as Class;
      }
   }
}

