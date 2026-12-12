package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class OrbmentGained extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function OrbmentGained()
      {
         super();
         this.resourceDic["SJ_Orbment_Gained"] = getDefinitionByName("SJ_Orbment_Gained") as Class;
         this.resourceDic["SJ_Orbment_Dropping0"] = getDefinitionByName("SJ_Orbment_Dropping0") as Class;
         this.resourceDic["SJ_Orbment_Dropping1"] = getDefinitionByName("SJ_Orbment_Dropping1") as Class;
         this.resourceDic["SJ_Orbment_Dropping2"] = getDefinitionByName("SJ_Orbment_Dropping2") as Class;
         this.resourceDic["SJ_Orbment_Dropping3"] = getDefinitionByName("SJ_Orbment_Dropping3") as Class;
         this.resourceDic["SJ_Orbment_Dropping4"] = getDefinitionByName("SJ_Orbment_Dropping4") as Class;
      }
   }
}

