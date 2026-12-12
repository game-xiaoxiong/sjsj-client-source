package func.mission
{
   import cfg.Global;
   import data.GameData;
   import data.newTask.NewTaskOneReward;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class MissionInfoPanel extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_rewardVec:Vector.<F_absGrid>;
      
      private var m_subTaskVec:Vector.<MissionSubTaskItem>;
      
      private var m_txtRenWuJieShao:F_label;
      
      private var m_txtRenWuMingZi:F_label;
      
      private var m_btnGuanBi:F_button;
      
      private var m_txtTaskTips:F_label;
      
      private var m_origionRewardX:Number;
      
      private var m_Xoffset:Number;
      
      public function MissionInfoPanel()
      {
         super();
         this.initName();
         this.addChild(this.m_content);
         this.layer = 9;
         this.hasMask = true;
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_TaskPanel_Mc") as MovieClip;
         this.m_rewardVec = new Vector.<F_absGrid>();
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            this.m_rewardVec.push(new F_absGrid(_loc1_,m_content["fla_mcRewardItem" + _loc1_]));
            _loc1_++;
         }
         this.m_subTaskVec = new Vector.<MissionSubTaskItem>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            this.m_subTaskVec.push(new MissionSubTaskItem(m_content["fla_mcZiRenWu" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_txtRenWuJieShao = new F_label(m_content["fla_txtRenWuJieShao"] as TextField);
         m_txtRenWuMingZi = new F_label(m_content["fla_txtRenWuMingZi"] as TextField);
         m_btnGuanBi = new F_button(m_content["fla_btnGuanBi"] as SimpleButton);
         m_txtTaskTips = new F_label(m_content["fla_txtTaskTips"] as TextField);
         m_btnGuanBi.addEventListener("click",onClose);
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         var _loc2_:MissionData = null;
         if(MissionModule.getInstance().stateData.isInfoPanelOpen && !MissionModule.getInstance().stateData.isShowNationTask && !MissionModule.getInstance().stateData.isCurrentShowTaskComplete)
         {
            _loc1_ = MissionModule.getInstance().stateData.taskInfoId;
            _loc2_ = DataMissionControl.getInstance().getMissionData(_loc1_);
            if(!_loc2_)
            {
               throw new Error("没有任务数据！id为" + _loc1_);
            }
            this.show();
            this.showData(_loc2_);
         }
         else
         {
            this.hide();
         }
      }
      
      private function showData(param1:MissionData) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:NewTaskOneReward = null;
         var _loc6_:PropBaseData = null;
         if(!param1)
         {
            throw new Error("没有任务数据！");
         }
         this.m_txtRenWuJieShao.text = param1.describe;
         this.m_txtRenWuMingZi.text = param1.taskName;
         m_txtTaskTips.text = param1.tips;
         var _loc5_:int = param1.getRewardNum();
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            if(param1.subTaskVec.length > _loc3_ && param1.subTaskVec[_loc3_])
            {
               this.m_subTaskVec[_loc3_].visible = true;
               this.m_subTaskVec[_loc3_].showData(param1.subTaskVec[_loc3_],param1.taskId);
            }
            else
            {
               this.m_subTaskVec[_loc3_].visible = false;
            }
            _loc3_++;
         }
         _loc4_ = 0;
         while(_loc4_ < this.m_rewardVec.length)
         {
            if(param1.getRewardById(_loc4_))
            {
               this.m_rewardVec[_loc4_].visible = true;
               _loc2_ = param1.getRewardById(_loc4_);
               _loc6_ = GameData.g_propList.getProp(_loc2_.id);
               if(_loc6_)
               {
                  _loc6_.curHeapNum = _loc2_.num;
                  this.m_rewardVec[_loc4_].addOrUpdateIcon(_loc6_);
               }
            }
            else
            {
               this.m_rewardVec[_loc4_].visible = false;
            }
            _loc4_++;
         }
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         var _loc2_:int = MissionModule.getInstance().stateData.taskInfoId;
         MissionModule.getInstance().closeTaskInfo();
      }
   }
}

