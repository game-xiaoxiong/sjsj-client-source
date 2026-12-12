package func.explore.ui
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import func.explore.ExploreModule;
   import func.explore.data.TaskItemData;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class TaskItemUI
   {
      
      private var m_content:MovieClip;
      
      private var m_txtTaskInfo:TextField;
      
      private var m_mcRewarded:MovieClip;
      
      private var m_btnExchange:F_button;
      
      private var m_mcRewardGrid:F_absGrid;
      
      private var m_taskItemData:TaskItemData;
      
      private var m_taskInfoStr:String;
      
      private var m_status:int;
      
      private var m_prop:PropBaseData;
      
      public function TaskItemUI(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         m_txtTaskInfo = m_content["fla_txtTaskInfo"] as TextField;
         var _loc2_:TextFormat = m_txtTaskInfo.defaultTextFormat;
         _loc2_.bold = true;
         m_txtTaskInfo.defaultTextFormat = _loc2_;
         m_mcRewarded = m_content["fla_mcRewarded"] as MovieClip;
         m_btnExchange = new F_button(m_content["fla_btnExchange"] as SimpleButton);
         m_mcRewardGrid = new F_absGrid(0,m_content["fla_mcRewardGrid"]);
         m_btnExchange.addEventListener("click",onExchange);
      }
      
      protected function onExchange(param1:Event) : void
      {
         ExploreModule.getInstance().requestExchange(m_taskItemData.taskId);
      }
      
      public function get taskItemData() : TaskItemData
      {
         return m_taskItemData;
      }
      
      public function set taskItemData(param1:TaskItemData) : void
      {
         m_taskItemData = param1;
         taskInfoStr = m_taskItemData.taskInfo;
         status = m_taskItemData.status;
         prop = m_taskItemData.propVec[0];
      }
      
      private function set prop(param1:PropBaseData) : void
      {
         m_prop = param1;
         m_mcRewardGrid.addOrUpdateIcon(m_prop);
      }
      
      private function set status(param1:int) : void
      {
         m_status = param1;
         switch(m_status)
         {
            case 0:
               m_mcRewarded.visible = false;
               m_btnExchange.enabled = false;
               m_btnExchange.visible = true;
               break;
            case 1:
               m_mcRewarded.visible = false;
               m_btnExchange.enabled = true;
               m_btnExchange.visible = true;
               break;
            case 2:
               m_mcRewarded.visible = true;
               m_btnExchange.visible = false;
               break;
            default:
               PromptControl.getInstance().debugText("状态码错误");
         }
      }
      
      private function set taskInfoStr(param1:String) : void
      {
         m_taskInfoStr = param1;
         m_txtTaskInfo.text = m_taskInfoStr;
      }
   }
}

