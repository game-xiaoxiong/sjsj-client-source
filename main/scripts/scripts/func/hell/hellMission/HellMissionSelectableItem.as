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
   import ui.properties.TypeSetting;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class HellMissionSelectableItem
   {
      
      private var m_content:MovieClip;
      
      private var m_data:HellMissionData;
      
      private var m_txtName:F_label;
      
      private var m_txtContent:F_label;
      
      private var m_txtReward:F_label;
      
      private var m_btnGetTask:F_button;
      
      public function HellMissionSelectableItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_txtName = new F_label(m_content["fla_txtName"] as TextField);
         m_txtContent = new F_label(m_content["fla_txtContent"] as TextField);
         m_txtReward = new F_label(m_content["fla_txtReward"] as TextField);
         m_btnGetTask = new F_button(m_content["fla_btnGet"] as SimpleButton);
         m_btnGetTask.addEventListener("click",onGetTask);
      }
      
      private function onGetTask(param1:MouseEvent) : void
      {
         if(m_data)
         {
            HellMapControl.getInstance().tryGetTask(m_data);
         }
      }
      
      public function reset(param1:HellMissionData) : void
      {
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         m_data = param1;
         var _loc4_:String = TypeSetting.getFontColor(m_data.quality);
         var _loc2_:PackRewardConfigDataItem = PackRewardConfigData.getInstance().getItem(m_data.rewardId);
         var _loc3_:PropBaseData = _loc2_.getRewardById(30122);
         var _loc5_:String = _loc4_ + "功勋+" + m_data.reputation;
         if(_loc3_)
         {
            _loc5_ += "，" + _loc3_.name + "+" + _loc3_.curHeapNum;
         }
         _loc5_ += "</font>";
         m_txtName.htmlText = _loc4_ + m_data.subCond.name + "</font>";
         m_txtContent.htmlText = _loc4_ + m_data.subCond.describe + "</font>";
         m_txtReward.htmlText = _loc5_;
      }
   }
}

