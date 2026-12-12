package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class KingdomAnimation extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function KingdomAnimation()
      {
         super();
         this.resourceDic["Kingdom_OtherFail_Mc"] = getDefinitionByName("Kingdom_OtherFail_Mc") as Class;
         this.resourceDic["Kingdom_Loading_Mc"] = getDefinitionByName("Kingdom_Loading_Mc") as Class;
         this.resourceDic["Kingdom_OtherLoading_Mc"] = getDefinitionByName("Kingdom_OtherLoading_Mc") as Class;
      }
   }
}

