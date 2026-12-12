package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="500",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class BuffSelectPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function BuffSelectPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["BuffSelect_Main_Panel"] = getDefinitionByName("BuffSelect_Main_Panel") as Class;
         this.resourceDic["SkillSelect_Main_Panel"] = getDefinitionByName("SkillSelect_Main_Panel") as Class;
      }
   }
}

