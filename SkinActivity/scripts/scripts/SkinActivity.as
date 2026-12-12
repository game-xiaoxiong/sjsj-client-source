package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class SkinActivity extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SkinActivity()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SkinActivityPanel"] = getDefinitionByName("SkinActivityPanel") as Class;
      }
   }
}

