package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class SoulChoicePanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulChoicePanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_SoulChoicePanel"] = getDefinitionByName("SJ_SoulChoicePanel") as Class;
         this.resourceDic["SJ_SoulSelectPanel"] = getDefinitionByName("SJ_SoulSelectPanel") as Class;
         this.resourceDic["SJ_BatchUsePanel"] = getDefinitionByName("SJ_BatchUsePanel") as Class;
         this.resourceDic["SJ_ItemGmTxtPanel"] = getDefinitionByName("SJ_ItemGmTxtPanel") as Class;
      }
   }
}

