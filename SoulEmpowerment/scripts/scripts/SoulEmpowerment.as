package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class SoulEmpowerment extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulEmpowerment()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_SoulEmpowerment_Panel"] = getDefinitionByName("SJ_SoulEmpowerment_Panel") as Class;
      }
   }
}

