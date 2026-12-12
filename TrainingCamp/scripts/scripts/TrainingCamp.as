package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class TrainingCamp extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function TrainingCamp()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["TrainingCampPanel"] = getDefinitionByName("TrainingCampPanel") as Class;
         this.resourceDic["SJ_ItemTrainRender"] = getDefinitionByName("SJ_ItemTrainRender") as Class;
      }
   }
}

