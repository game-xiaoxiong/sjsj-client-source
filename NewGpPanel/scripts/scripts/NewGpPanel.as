package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#000000",frameRate="24")]
   public class NewGpPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function NewGpPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["NewGpPanel_Mainview_Mc"] = getDefinitionByName("NewGpPanel_Mainview_Mc") as Class;
         this.resourceDic["NewGpPanel_GPInfo_Mc"] = getDefinitionByName("NewGpPanel_GPInfo_Mc") as Class;
         this.resourceDic["GP_RIGHT1_TEXT_Png"] = getDefinitionByName("GP_RIGHT1_TEXT_Png") as Class;
         this.resourceDic["GP_RIGHT11_TEXT_Png"] = getDefinitionByName("GP_RIGHT11_TEXT_Png") as Class;
         this.resourceDic["GP_RIGHT12_TEXT_Png"] = getDefinitionByName("GP_RIGHT12_TEXT_Png") as Class;
      }
   }
}

