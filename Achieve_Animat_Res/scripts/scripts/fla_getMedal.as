package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class fla_getMedal extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function fla_getMedal()
      {
         super();
         this.resourceDic["SJ_getMedal"] = getDefinitionByName("SJ_getMedal") as Class;
      }
   }
}

