package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="565",backgroundColor="#ffffff",frameRate="24")]
   public class ChuoChuoWo extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function ChuoChuoWo()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_ChuoChuoGun"] = getDefinitionByName("Fla_ChuoChuoGun") as Class;
         this.resourceDic["SJ_ChuoChuoWo_Panel"] = getDefinitionByName("SJ_ChuoChuoWo_Panel") as Class;
      }
   }
}

