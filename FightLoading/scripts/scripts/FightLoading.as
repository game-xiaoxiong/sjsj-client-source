package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class FightLoading extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function FightLoading()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_Loading_FightLoading"] = getDefinitionByName("SJ_Loading_FightLoading") as Class;
         this.resourceDic["SJ_Loading_CompeteLoading"] = getDefinitionByName("SJ_Loading_CompeteLoading") as Class;
         this.resourceDic["SJ_Loading_CompeteLoading_BoxReward"] = getDefinitionByName("SJ_Loading_CompeteLoading_BoxReward") as Class;
         this.resourceDic["SJ_Loading_CompeteLoading_Box"] = getDefinitionByName("SJ_Loading_CompeteLoading_Box") as Class;
         this.resourceDic["SJ_Loading_CompeteLoading_Down"] = getDefinitionByName("SJ_Loading_CompeteLoading_Down") as Class;
         this.resourceDic["SJ_Loading_CompeteLoading_Up"] = getDefinitionByName("SJ_Loading_CompeteLoading_Up") as Class;
      }
   }
}

