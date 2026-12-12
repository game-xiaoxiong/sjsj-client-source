package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class FirstChargeQuestion extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function FirstChargeQuestion()
      {
         super();
         this.resourceDic["Fla_FirstChargeQuestion_Mc"] = getDefinitionByName("Fla_FirstChargeQuestion_Mc") as Class;
      }
   }
}

