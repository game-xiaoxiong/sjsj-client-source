package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class BarrackReward extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function BarrackReward()
      {
         super();
         this.resourceDic["BarrackReward_Main"] = getDefinitionByName("BarrackReward_Main") as Class;
      }
   }
}

