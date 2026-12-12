package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GodCamp_TeamPass extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function GodCamp_TeamPass()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["GodCamp_TeamPass_Mc"] = getDefinitionByName("GodCamp_TeamPass_Mc") as Class;
      }
   }
}

