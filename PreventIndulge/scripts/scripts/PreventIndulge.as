package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class PreventIndulge extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function PreventIndulge()
      {
         super();
         this.resourceDic["Fla_preventIndulge_Register"] = getDefinitionByName("Fla_preventIndulge_Register") as Class;
         this.resourceDic["Fla_preventIndulge_Describe"] = getDefinitionByName("Fla_preventIndulge_Describe") as Class;
         this.resourceDic["Fla_preventIndulge_Hint"] = getDefinitionByName("Fla_preventIndulge_Hint") as Class;
      }
   }
}

