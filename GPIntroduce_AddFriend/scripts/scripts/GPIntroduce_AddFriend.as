package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GPIntroduce_AddFriend extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function GPIntroduce_AddFriend()
      {
         super();
         this.resourceDic["SJ_GPAdv_AddFriend"] = getDefinitionByName("SJ_GPAdv_AddFriend") as Class;
      }
   }
}

