package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class SuperEvolution extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SuperEvolution()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SuperEvolution_Pass_Panel"] = getDefinitionByName("SuperEvolution_Pass_Panel") as Class;
         this.resourceDic["SuperEvolution_Select_Panel"] = getDefinitionByName("SuperEvolution_Select_Panel") as Class;
         this.resourceDic["SuperEvolution_Hint_Panel"] = getDefinitionByName("SuperEvolution_Hint_Panel") as Class;
         this.resourceDic["SuperEvolution_Skill1_Panel"] = getDefinitionByName("SuperEvolution_Skill1_Panel") as Class;
         this.resourceDic["SuperEvolution_Skill2_Panel"] = getDefinitionByName("SuperEvolution_Skill2_Panel") as Class;
         this.resourceDic["SuperEvolution_Animation_1"] = getDefinitionByName("SuperEvolution_Animation_1") as Class;
         this.resourceDic["SuperEvolution_Animation_2"] = getDefinitionByName("SuperEvolution_Animation_2") as Class;
         this.resourceDic["SuperEvolution_Animation_3"] = getDefinitionByName("SuperEvolution_Animation_3") as Class;
         this.resourceDic["SuperEvolution_Animation_4"] = getDefinitionByName("SuperEvolution_Animation_4") as Class;
         this.resourceDic["SuperEvolution_Animation_5"] = getDefinitionByName("SuperEvolution_Animation_5") as Class;
         this.resourceDic["SuperEvolution_Animation_6"] = getDefinitionByName("SuperEvolution_Animation_6") as Class;
         this.resourceDic["SuperEvolution_Bitmap_1"] = getDefinitionByName("SuperEvolution_Bitmap_1") as Class;
         this.resourceDic["SuperEvolution_Bitmap_2"] = getDefinitionByName("SuperEvolution_Bitmap_2") as Class;
         this.resourceDic["SuperEvolution_Bitmap_3"] = getDefinitionByName("SuperEvolution_Bitmap_3") as Class;
         this.resourceDic["SuperEvolution_Bitmap_4"] = getDefinitionByName("SuperEvolution_Bitmap_4") as Class;
         this.resourceDic["SuperEvolution_Bitmap_5"] = getDefinitionByName("SuperEvolution_Bitmap_5") as Class;
         this.resourceDic["SuperEvolution_Bitmap_6"] = getDefinitionByName("SuperEvolution_Bitmap_6") as Class;
      }
   }
}

