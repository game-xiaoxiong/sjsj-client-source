package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class EnergyUse extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function EnergyUse()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_Energy_QuickUsePanel"] = getDefinitionByName("SJ_Energy_QuickUsePanel") as Class;
      }
   }
}

