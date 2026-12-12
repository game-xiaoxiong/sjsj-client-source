package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class SoulWalkedPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulWalkedPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_SoulWalkedMain"] = getDefinitionByName("SJ_SoulWalkedMain") as Class;
         this.resourceDic["SJ_WalkedRender"] = getDefinitionByName("SJ_WalkedRender") as Class;
      }
   }
}

