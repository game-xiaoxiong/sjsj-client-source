package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class CommonChooseSoulPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function CommonChooseSoulPanel()
      {
         super();
         this.resourceDic["Fla_HandBookCollect_Choose_Mc"] = getDefinitionByName("Fla_HandBookCollect_Choose_Mc") as Class;
      }
   }
}

