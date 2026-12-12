package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class treemanBoss extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function treemanBoss()
      {
         super();
         this.resourceDic["Backgroud_background.jpg"] = getDefinitionByName("Backgroud_background.jpg") as Class;
         this.resourceDic["Backgroud_background_die.jpg"] = getDefinitionByName("Backgroud_background_die.jpg") as Class;
         this.resourceDic["tree_head_face.png"] = getDefinitionByName("tree_head_face.png") as Class;
         this.resourceDic["tree_head_face_die.png"] = getDefinitionByName("tree_head_face_die.png") as Class;
         this.resourceDic["Backgroud_front01.png"] = getDefinitionByName("Backgroud_front01.png") as Class;
         this.resourceDic["Backgroud_front02.png"] = getDefinitionByName("Backgroud_front02.png") as Class;
         this.resourceDic["tree_arms_leave_front.png"] = getDefinitionByName("tree_arms_leave_front.png") as Class;
         this.resourceDic["tree_arms_leave_front2.png"] = getDefinitionByName("tree_arms_leave_front2.png") as Class;
         this.resourceDic["tree_arms_leave_front3.png"] = getDefinitionByName("tree_arms_leave_front3.png") as Class;
         this.resourceDic["tree_head_mouth.png"] = getDefinitionByName("tree_head_mouth.png") as Class;
         this.resourceDic["tree_head_mouth_die.png"] = getDefinitionByName("tree_head_mouth_die.png") as Class;
         this.resourceDic["tree_arms_tree_hands_Rfinger_a00.png"] = getDefinitionByName("tree_arms_tree_hands_Rfinger_a00.png") as Class;
         this.resourceDic["tree_arms_tree_hands_Rfinger_a01.png"] = getDefinitionByName("tree_arms_tree_hands_Rfinger_a01.png") as Class;
         this.resourceDic["tree_arms_tree_hands_Rfinger_b00.png"] = getDefinitionByName("tree_arms_tree_hands_Rfinger_b00.png") as Class;
         this.resourceDic["tree_arms_tree_hands_Rfinger_b01.png"] = getDefinitionByName("tree_arms_tree_hands_Rfinger_b01.png") as Class;
         this.resourceDic["tree_arms_tree_hands_Rfinger_c00.png"] = getDefinitionByName("tree_arms_tree_hands_Rfinger_c00.png") as Class;
         this.resourceDic["tree_arms_tree_hands_Rfinger_c01.png"] = getDefinitionByName("tree_arms_tree_hands_Rfinger_c01.png") as Class;
         this.resourceDic["tree_arms_Rforearm.png"] = getDefinitionByName("tree_arms_Rforearm.png") as Class;
         this.resourceDic["tree_arms_Rhand.png"] = getDefinitionByName("tree_arms_Rhand.png") as Class;
         this.resourceDic["tree_arms_Rshoulder.png"] = getDefinitionByName("tree_arms_Rshoulder.png") as Class;
         this.resourceDic["tree_arms_tree_hands_Rthumb_00.png"] = getDefinitionByName("tree_arms_tree_hands_Rthumb_00.png") as Class;
         this.resourceDic["tree_arms_tree_hands_Rthumb_01.png"] = getDefinitionByName("tree_arms_tree_hands_Rthumb_01.png") as Class;
      }
   }
}

