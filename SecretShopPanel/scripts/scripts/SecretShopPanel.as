package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class SecretShopPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SecretShopPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SecretShopPanel_MainView_Mc"] = getDefinitionByName("SecretShopPanel_MainView_Mc") as Class;
      }
   }
}

