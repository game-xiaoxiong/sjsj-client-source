package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class AnimalCamp extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function AnimalCamp()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["AnimalCampPanel"] = getDefinitionByName("AnimalCampPanel") as Class;
         this.resourceDic["AnimalCamp_UpGrade_Chi"] = getDefinitionByName("AnimalCamp_UpGrade_Chi") as Class;
         this.resourceDic["AnimalCamp_UpGrade_Egg"] = getDefinitionByName("AnimalCamp_UpGrade_Egg") as Class;
         this.resourceDic["AnimalCamp_Belong_Soul"] = getDefinitionByName("AnimalCamp_Belong_Soul") as Class;
         this.resourceDic["SJ_ItemRender"] = getDefinitionByName("SJ_ItemRender") as Class;
      }
   }
}

