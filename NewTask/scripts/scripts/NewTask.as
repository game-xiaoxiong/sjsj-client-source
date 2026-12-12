package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class NewTask extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function NewTask()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_TaskList_Gradual_Mc"] = getDefinitionByName("Fla_TaskList_Gradual_Mc") as Class;
         this.resourceDic["Fla_TestTaskPanel_Mc"] = getDefinitionByName("Fla_TestTaskPanel_Mc") as Class;
         this.resourceDic["Fla_TaskPanel_Mc"] = getDefinitionByName("Fla_TaskPanel_Mc") as Class;
         this.resourceDic["Fla_TaskList_Mc"] = getDefinitionByName("Fla_TaskList_Mc") as Class;
         this.resourceDic["Fla_TaskReward_Mc"] = getDefinitionByName("Fla_TaskReward_Mc") as Class;
         this.resourceDic["Fla_ZhaoYun_Png"] = getDefinitionByName("Fla_ZhaoYun_Png") as Class;
         this.resourceDic["Fla_NewTaskList_Mc"] = getDefinitionByName("Fla_NewTaskList_Mc") as Class;
      }
   }
}

