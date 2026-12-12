package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class SharedObject_Tips extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function SharedObject_Tips()
      {
         super();
         this.resourceDic["SJ_SharedObject_Tips"] = getDefinitionByName("SJ_SharedObject_Tips") as Class;
      }
   }
}

