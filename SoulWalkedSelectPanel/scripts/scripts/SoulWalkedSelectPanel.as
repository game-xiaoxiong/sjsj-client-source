package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class SoulWalkedSelectPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulWalkedSelectPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_SoulWalkedSelectPanel"] = getDefinitionByName("SJ_SoulWalkedSelectPanel") as Class;
      }
   }
}

