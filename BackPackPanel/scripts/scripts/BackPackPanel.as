package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#999999",frameRate="30")]
   public class BackPackPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function BackPackPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_BackPack_Window"] = getDefinitionByName("SJ_BackPack_Window") as Class;
         this.resourceDic["SJ_Backpack_Split"] = getDefinitionByName("SJ_Backpack_Split") as Class;
         this.resourceDic["SJ_Backpack_Sell"] = getDefinitionByName("SJ_Backpack_Sell") as Class;
         this.resourceDic["SJ_BackPack_SplitIcon"] = getDefinitionByName("SJ_BackPack_SplitIcon") as Class;
         this.resourceDic["SJ_BackPack_SellIcon"] = getDefinitionByName("SJ_BackPack_SellIcon") as Class;
         this.resourceDic["SJ_Backpack_IndebtLog"] = getDefinitionByName("SJ_Backpack_IndebtLog") as Class;
      }
   }
}

