package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="29")]
   public class DialogPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function DialogPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_GuidePassTalk"] = getDefinitionByName("Fla_GuidePassTalk") as Class;
         this.resourceDic["Fla_GuideTipPanel"] = getDefinitionByName("Fla_GuideTipPanel") as Class;
         this.resourceDic["Fla_GuideTalkingDialog"] = getDefinitionByName("Fla_GuideTalkingDialog") as Class;
         this.resourceDic["Fla_GuideTalkingDialog_Right"] = getDefinitionByName("Fla_GuideTalkingDialog_Right") as Class;
      }
   }
}

