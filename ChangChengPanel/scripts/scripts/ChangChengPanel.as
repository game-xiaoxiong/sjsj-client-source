package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class ChangChengPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function ChangChengPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_CHANGCHENG_Main"] = getDefinitionByName("SJ_CHANGCHENG_Main") as Class;
         this.resourceDic["SJ_CHANGCHENG_Letter"] = getDefinitionByName("SJ_CHANGCHENG_Letter") as Class;
      }
   }
}

