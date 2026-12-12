package funcFreshMan72.ui
{
   import data.GameData;
   import data.newTask.NewSubTaskData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mission.DataSubMissionControl;
   import func.mission.MissionModule;
   import funcFreshMan72.FreshMan72Control;
   import funcFreshMan72.data.FreshManConfigData;
   import funcFreshMan72.data.FreshManConfigDataItem;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class FreshManRewardItem extends CommonSubUI
   {
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_txtDesc:TextField;
      
      private var m_btnReward:F_button;
      
      private var m_btnGo:F_button;
      
      private var m_mcGot:MovieClip;
      
      private var m_subTaskData:NewSubTaskData;
      
      public function FreshManRewardItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         var _loc4_:int = 0;
         super(param1,param2,param3);
         m_gridVec = new Vector.<F_absGrid>();
         _loc4_ = 1;
         while(_loc4_ <= 2)
         {
            m_gridVec.push(new F_absGrid(_loc4_,m_content["fla_grid" + _loc4_]));
            _loc4_++;
         }
         m_txtDesc = m_content["fla_txtMissionInfo"];
         m_btnReward = new F_button(m_content["fla_btnReward"]);
         m_btnGo = new F_button(m_content["fla_btnGo"]);
         m_mcGot = m_content["fla_mcGot"];
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:FreshManConfigDataItem = FreshManConfigData.getInstance().getItem(m_uiIndex);
         m_subTaskData = DataSubMissionControl.getInstance().getSubTask(_loc2_.missionConId);
         if(m_subTaskData.arg1 == 2)
         {
            _loc1_ = int(FreshMan72Control.getInstance().funcData.progressHashMap.getValue(_loc2_.id));
            m_txtDesc.text = m_subTaskData.describe + StringUtil.format("({0}/{1})",_loc1_,m_subTaskData.arg1);
         }
         else
         {
            m_txtDesc.text = m_subTaskData.describe;
         }
         if(GameData.me.sex == 0)
         {
            updateRewardGrid(m_gridVec,_loc2_.femaleRewardVec);
         }
         else
         {
            updateRewardGrid(m_gridVec,_loc2_.maleRewardVec);
         }
         switch(FreshMan72Control.getInstance().funcData.getRewardStatus(_loc2_.id))
         {
            case 0:
               m_btnReward.visible = false;
               m_btnGo.visible = true;
               m_mcGot.visible = false;
               m_btnGo.addEventListener("click",onGoClick);
               m_btnReward.removeEventListener("click",onRewardClick);
               if(m_subTaskData.type == 0)
               {
                  m_btnReward.visible = true;
                  m_btnReward.appGrey(true);
                  m_btnGo.visible = false;
                  m_btnGo.removeEventListener("click",onGoClick);
               }
               break;
            case 1:
               m_btnReward.visible = true;
               m_btnReward.appGrey(false);
               m_btnGo.visible = false;
               m_mcGot.visible = false;
               m_btnReward.addEventListener("click",onRewardClick);
               m_btnGo.removeEventListener("click",onGoClick);
               break;
            case 2:
               m_btnReward.visible = true;
               m_btnReward.appGrey(true);
               m_btnGo.visible = false;
               m_mcGot.visible = true;
               m_btnGo.removeEventListener("click",onGoClick);
               m_btnReward.removeEventListener("click",onRewardClick);
         }
      }
      
      private function onGoClick(param1:MouseEvent) : void
      {
         MissionModule.getInstance().missionJumpModule(m_subTaskData);
      }
      
      private function onRewardClick(param1:MouseEvent) : void
      {
         var _loc2_:FreshManConfigDataItem = FreshManConfigData.getInstance().getItem(m_uiIndex);
         if(CommonUtils.checkBagEnoughWithNum(0,_loc2_.rewardVec.length))
         {
            FreshMan72Control.getInstance().requestSubReward(m_uiIndex);
         }
         else if(!(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3))
         {
            PromptControl.getInstance().autoDestroyText("时装背包已满，开通GP可以增加时装背包格子");
         }
      }
      
      private function updateRewardGrid(param1:Vector.<F_absGrid>, param2:Vector.<PropBaseData>) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(_loc3_ >= param2.length)
            {
               param1[_loc3_].visible = false;
            }
            else
            {
               param1[_loc3_].addOrUpdateIcon(param2[_loc3_]);
            }
            _loc3_++;
         }
      }
   }
}

