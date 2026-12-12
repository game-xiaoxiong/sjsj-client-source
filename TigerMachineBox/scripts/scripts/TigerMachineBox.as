package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class TigerMachineBox extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function TigerMachineBox()
      {
         super();
         this.resourceDic["TigerMachineBox_MainView_Mc"] = getDefinitionByName("TigerMachineBox_MainView_Mc") as Class;
      }
   }
}

