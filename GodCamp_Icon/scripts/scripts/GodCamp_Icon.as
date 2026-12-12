package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GodCamp_Icon extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function GodCamp_Icon()
      {
         super();
         this.resourceDic["GodCamp_Icon_MainView"] = getDefinitionByName("GodCamp_Icon_MainView") as Class;
         this.resourceDic["GodCamp_Icon_Bianjie1"] = getDefinitionByName("GodCamp_Icon_Bianjie1") as Class;
         this.resourceDic["GodCamp_Icon_Xiangzheng1"] = getDefinitionByName("GodCamp_Icon_Xiangzheng1") as Class;
         this.resourceDic["GodCamp_Icon_Bianjie2"] = getDefinitionByName("GodCamp_Icon_Bianjie2") as Class;
         this.resourceDic["GodCamp_Icon_Xiangzheng2"] = getDefinitionByName("GodCamp_Icon_Xiangzheng2") as Class;
         this.resourceDic["GodCamp_Icon_Bianjie3"] = getDefinitionByName("GodCamp_Icon_Bianjie3") as Class;
         this.resourceDic["GodCamp_Icon_Xiangzheng3"] = getDefinitionByName("GodCamp_Icon_Xiangzheng3") as Class;
         this.resourceDic["GodCamp_Icon_Zimu1"] = getDefinitionByName("GodCamp_Icon_Zimu1") as Class;
         this.resourceDic["GodCamp_Icon_Zimu2"] = getDefinitionByName("GodCamp_Icon_Zimu2") as Class;
         this.resourceDic["GodCamp_Icon_Zimu3"] = getDefinitionByName("GodCamp_Icon_Zimu3") as Class;
         this.resourceDic["GodCamp_Icon_Beijing1"] = getDefinitionByName("GodCamp_Icon_Beijing1") as Class;
         this.resourceDic["GodCamp_Icon_Beijing2"] = getDefinitionByName("GodCamp_Icon_Beijing2") as Class;
         this.resourceDic["GodCamp_Icon_Beijing3"] = getDefinitionByName("GodCamp_Icon_Beijing3") as Class;
      }
   }
}

