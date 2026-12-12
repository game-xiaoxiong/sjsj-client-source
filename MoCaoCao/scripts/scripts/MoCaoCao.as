package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class MoCaoCao extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function MoCaoCao()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["fla_awakeskill_MoCaoCao"] = getDefinitionByName("fla_awakeskill_MoCaoCao") as Class;
      }
   }
}

