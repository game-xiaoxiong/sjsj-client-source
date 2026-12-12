package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class SoulPalace_Res extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulPalace_Res()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_SoulPalaceView"] = getDefinitionByName("SJ_SoulPalaceView") as Class;
      }
   }
}

