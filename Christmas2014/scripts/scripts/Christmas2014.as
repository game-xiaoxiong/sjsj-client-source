package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class Christmas2014 extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function Christmas2014()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Christmas2014_MainView_mc"] = getDefinitionByName("Christmas2014_MainView_mc") as Class;
      }
   }
}

