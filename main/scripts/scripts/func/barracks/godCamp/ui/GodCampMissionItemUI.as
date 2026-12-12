package func.barracks.godCamp.ui
{
   import data.newTask.NewSubTaskData;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import func.barracks.data.GodCampConfigData;
   import func.barracks.data.GodCampMissionConfigData;
   import func.barracks.data.GodCampMissionConfigDataItem;
   import func.barracks.data.GodCampMissionData;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.GodCampFuncCfg;
   import func.mission.DataSubMissionControl;
   import ui.commonComponent.CommonSubUI;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class GodCampMissionItemUI extends CommonSubUI
   {
      
      private var m_txtMissionTip:TextField;
      
      private var m_txtMissionReward:TextField;
      
      private var m_btnTake:GodCampFuncBtn;
      
      private var m_btnProgress:SimpleButton;
      
      private var m_btnFinish:SimpleButton;
      
      private var m_btnReward:GodCampFuncBtn;
      
      private var m_funcData:GodCampBuildingData;
      
      private var m_arr:Array = ["与军营成员组队去女生宿舍楼下唱小苹果","集齐5201314个神军石送给军营长","在军营群聊中发:\"我爱芙蓉姐姐\""];
      
      public function GodCampMissionItemUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtMissionTip = m_content["fla_txtMissionTip"];
         m_txtMissionReward = m_content["fla_txtMissionReward"];
         m_btnReward = new GodCampFuncBtn(m_content["fla_btnReward"],4,m_parentPanel);
         m_txtMissionTip.text = m_arr[m_uiIndex - 1];
         m_btnFinish = m_content["fla_btnFinish"];
         m_btnProgress = m_content["fla_btnProgress"];
         m_btnTake = new GodCampFuncBtn(m_content["fla_btnTakeMission"],GodCampFuncCfg.FUNC_MISSION_TAKE);
         m_btnReward.updateParamArr(m_uiIndex);
         m_btnTake.updateParamArr(m_uiIndex);
         m_funcData = GodCampControl.getInstance().godCampFuncData;
      }
      
      override public function abs_update() : void
      {
         var _loc1_:GodCampMissionData = null;
         var _loc3_:NewSubTaskData = null;
         var _loc7_:String = null;
         super.abs_update();
         m_btnFinish.visible = false;
         m_btnProgress.visible = false;
         m_btnReward.visible = false;
         m_btnTake.visible = false;
         var _loc8_:int = int(m_funcData.missionList[m_uiIndex - 1]);
         var _loc6_:int = 0;
         if(m_funcData.missionDataDic[_loc8_])
         {
            _loc1_ = m_funcData.missionDataDic[_loc8_];
            _loc6_ = _loc1_.missionStatus;
            _loc3_ = _loc1_.missionCondItem;
         }
         else
         {
            _loc3_ = DataSubMissionControl.getInstance().getSubTask(_loc8_);
         }
         if(_loc3_ == null)
         {
            return;
         }
         m_content.visible = true;
         var _loc5_:String = _loc3_.describe;
         var _loc2_:GodCampMissionConfigDataItem = GodCampMissionConfigData.getInstance().getItem(_loc8_);
         _loc7_ = _loc2_.rewardDesc;
         if(_loc3_.totalProgress == 0)
         {
            m_txtMissionTip.text = StringUtil.format("{0} ",_loc5_);
         }
         else
         {
            m_txtMissionTip.text = StringUtil.format("{0} ({1}/{2})",_loc5_,_loc3_.progress,_loc3_.totalProgress);
         }
         m_txtMissionReward.text = _loc7_ + "";
         if(GodCampControl.getInstance().taskExploitList[m_uiIndex - 1] > 0)
         {
            m_txtMissionReward.text = _loc7_ + "" + "、" + GodCampControl.getInstance().taskExploitList[m_uiIndex - 1] + "x" + "军功";
         }
         var _loc4_:uint = uint(GodCampConfigData.POS_COLOR[4 - _loc2_.colorType]);
         m_txtMissionReward.textColor = _loc4_;
         m_txtMissionTip.textColor = _loc4_;
         switch(_loc6_)
         {
            case 0:
               m_btnTake.visible = true;
               break;
            case 1:
               m_btnProgress.visible = true;
               m_btnProgress.enabled = false;
               break;
            case 2:
               m_btnReward.visible = true;
               break;
            case 3:
               m_btnFinish.visible = true;
               m_btnFinish.enabled = false;
         }
      }
   }
}

