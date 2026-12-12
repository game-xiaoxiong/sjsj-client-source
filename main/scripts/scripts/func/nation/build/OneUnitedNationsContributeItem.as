package func.nation.build
{
   import data.newTask.NewSubTaskData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mission.MissionModule;
   import func.nation.UnitedNationsModule;
   import func.nation.UnitedNationsXMLData;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class OneUnitedNationsContributeItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_textMissionDesc:F_label;
      
      private var m_textProgress:F_label;
      
      private var m_textHonor:F_label;
      
      private var m_btnQuickStart:F_button;
      
      private var m_origionY:Number;
      
      private var m_conditionData:NewSubTaskData;
      
      public function OneUnitedNationsContributeItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_textMissionDesc = new F_label(m_content["fla_textMissionDesc"] as TextField);
         m_textHonor = new F_label(m_content["fla_textHonor"] as TextField);
         m_origionY = m_textHonor.textField.y;
         m_textProgress = new F_label(m_content["fla_textProgress"] as TextField);
         m_btnQuickStart = new F_button(m_content["fla_btnQuickStart"] as SimpleButton);
         m_btnQuickStart.addEventListener("click",onQuickStart);
      }
      
      private function onQuickStart(param1:MouseEvent) : void
      {
         if(this.m_conditionData)
         {
            if(MissionModule.getInstance().missionJumpModule(this.m_conditionData))
            {
               UnitedNationsModule.getInstance().closePanel();
            }
         }
      }
      
      public function refresh() : void
      {
         var _loc2_:int = this.m_index + 4 * UnitedNationsModule.getInstance().contributePage;
         var _loc1_:UnitedNationsContributeInfo = UnitedNationsModule.getInstance().getContributeInfoByIndex(_loc2_);
         if(!_loc1_)
         {
            this.m_content.visible = false;
            return;
         }
         this.m_content.visible = true;
         m_textMissionDesc.text = _loc1_.subTask.describe;
         m_conditionData = _loc1_.subTask;
         switch(_loc1_.subTask.state)
         {
            case 0:
               m_textProgress.text = _loc1_.subTask.progress + "/" + _loc1_.subTask.totalProgress;
               this.m_btnQuickStart.visible = true;
               m_textHonor.textField.y = this.m_origionY;
               break;
            case 1:
               m_textProgress.text = "已完成";
               this.m_btnQuickStart.visible = false;
               m_textHonor.textField.y = this.m_textProgress.y;
               break;
            default:
               m_textProgress.text = "状态出错";
               this.m_btnQuickStart.visible = false;
               m_textHonor.textField.y = this.m_textProgress.y;
         }
         m_textHonor.text = UnitedNationsXMLData.getInstance().getHonorDescribeByContributeInfo(_loc1_);
      }
   }
}

