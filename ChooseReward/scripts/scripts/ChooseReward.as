package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class ChooseReward extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function ChooseReward()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["ChooseReward_MainView_Mc"] = getDefinitionByName("ChooseReward_MainView_Mc") as Class;
      }
   }
}

