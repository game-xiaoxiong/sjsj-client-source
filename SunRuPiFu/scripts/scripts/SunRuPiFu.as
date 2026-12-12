package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class SunRuPiFu extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SunRuPiFu()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["fla_awakeskill_SunRuPiFu"] = getDefinitionByName("fla_awakeskill_SunRuPiFu") as Class;
      }
   }
}

