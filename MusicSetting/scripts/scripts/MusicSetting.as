package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="500",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class MusicSetting extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function MusicSetting()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["MusicSettingPanel"] = getDefinitionByName("MusicSettingPanel") as Class;
         this.resourceDic["phone_setting"] = getDefinitionByName("phone_setting") as Class;
      }
   }
}

