package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class WeaponGhostAppraisal extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function WeaponGhostAppraisal()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_WeaponGhost_Appraisal"] = getDefinitionByName("SJ_WeaponGhost_Appraisal") as Class;
         this.resourceDic["SJ_WeaponGhost_AppraisalLottery"] = getDefinitionByName("SJ_WeaponGhost_AppraisalLottery") as Class;
         this.resourceDic["SJ_WeaponGhost_AppraisalLotteryFive"] = getDefinitionByName("SJ_WeaponGhost_AppraisalLotteryFive") as Class;
      }
   }
}

