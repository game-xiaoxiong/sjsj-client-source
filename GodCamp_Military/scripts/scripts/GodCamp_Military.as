package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GodCamp_Military extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function GodCamp_Military()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["GodCamp_Military_Mc"] = getDefinitionByName("GodCamp_Military_Mc") as Class;
      }
   }
}

