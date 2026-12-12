package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GMMail extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function GMMail()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["fla_mcMailPanel"] = getDefinitionByName("fla_mcMailPanel") as Class;
         this.resourceDic["fla_mcMailDetail"] = getDefinitionByName("fla_mcMailDetail") as Class;
      }
   }
}

