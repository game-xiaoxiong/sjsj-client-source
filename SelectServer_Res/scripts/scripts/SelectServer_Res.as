package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#666666",frameRate="24")]
   public class SelectServer_Res extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SelectServer_Res()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_SelectServer_MainView"] = getDefinitionByName("SJ_SelectServer_MainView") as Class;
      }
   }
}

