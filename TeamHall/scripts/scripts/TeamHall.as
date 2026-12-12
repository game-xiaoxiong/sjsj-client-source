package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="500",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class TeamHall extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function TeamHall()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["TeamHall_Main_MC"] = getDefinitionByName("TeamHall_Main_MC") as Class;
         this.resourceDic["SelectPass_Main_MC"] = getDefinitionByName("SelectPass_Main_MC") as Class;
         this.resourceDic["SJ_SelectPass_Render"] = getDefinitionByName("SJ_SelectPass_Render") as Class;
      }
   }
}

