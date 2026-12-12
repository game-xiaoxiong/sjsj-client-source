package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class SportGameActivity extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SportGameActivity()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SportGameActivity_MainView_Mc"] = getDefinitionByName("SportGameActivity_MainView_Mc") as Class;
      }
   }
}

