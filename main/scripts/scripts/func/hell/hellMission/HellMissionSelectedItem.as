package func.hell.hellMission
{
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMission.data.HellMissionData;
   import func.mission.MissionModule;
   import ui.properties.TypeSetting;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class HellMissionSelectedItem
   {
      
      private var m_content:MovieClip;
      
      private var m_data:HellMissionData;
      
      private var m_txtName:F_label;
      
      private var m_txtContent:F_label;
      
      private var m_txtProgress:F_label;
      
      private var m_txtReward:F_label;
      
      private var m_btnGo:F_button;
      
      private var m_btnGet:F_button;
      
      public function HellMissionSelectedItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_txtName = new F_label(m_content["fla_txtName"] as TextField);
         m_txtContent = new F_label(m_content["fla_txtContent"] as TextField);
         m_txtProgress = new F_label(m_content["fla_txtProgress"] as TextField);
         m_txtReward = new F_label(m_content["fla_txtReward"] as TextField);
         m_btnGo = new F_button(m_content["fla_btnGo"] as SimpleButton);
         m_btnGet = new F_button(m_content["fla_btnGet"] as SimpleButton);
         m_btnGo.addEventListener("click",onGo);
         m_btnGet.addEventListener("click",onGo);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         if(m_data)
         {
            if(m_data.subCond.state == 0)
            {
               HellMapControl.getInstance().closeHellMissionPanel();
               MissionModule.getInstance().missionJumpModule(m_data.subCond);
            }
            else
            {
               HellMapControl.getInstance().tryGetReward(m_data.condId);
            }
         }
      }
      
      public function reset(param1:HellMissionData) : void
      {
         var _loc2_:PackRewardConfigDataItem = null;
         var _loc3_:PropBaseData = null;
         var _loc5_:String = null;
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         m_data = param1;
         var _loc4_:String = TypeSetting.getFontColor(m_data.quality);
         m_txtName.htmlText = _loc4_ + m_data.subCond.name + "</font>";
         m_txtContent.htmlText = _loc4_ + m_data.subCond.describe + "</font>";
         if(m_data.subCond.state == 1)
         {
            _loc2_ = PackRewardConfigData.getInstance().getItem(m_data.rewardId);
            _loc3_ = _loc2_.getRewardById(30122);
            _loc5_ = _loc4_ + "功勋+" + m_data.reputation;
            if(_loc3_)
            {
               _loc5_ += "，" + _loc3_.name + "+" + _loc3_.curHeapNum;
            }
            _loc5_ += "</font>";
            m_txtReward.visible = true;
            m_txtProgress.visible = false;
            m_txtReward.htmlText = _loc5_;
         }
         else
         {
            m_txtReward.visible = false;
            m_txtProgress.visible = true;
            m_txtProgress.htmlText = _loc4_ + m_data.subCond.progress + "/" + m_data.subCond.totalProgress + "</font>";
         }
         m_btnGo.visible = false;
         m_btnGet.visible = false;
         if(m_data.subCond.state == 0)
         {
            m_btnGo.visible = true;
         }
         else
         {
            m_btnGet.visible = true;
         }
      }
   }
}

