package func.mission
{
   import cfg.staticCFG;
   import control.DelayManage;
   import data.GameData;
   import data.newTask.NewTaskOneReward;
   import data.propData.PropBaseData;
   import data.taskData.TaskDataUtil;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.OldPlayerBack.protocal.OldPlayerBackSend;
   import func.anniversary2.Anniversary2Controller;
   import func.rewardBubble.RewardBubbleControl;
   import module.ModuleManager;
   import module.StaticModule;
   import net.protocol.newTask.Send;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class MissionCompletePanel extends CommonWindow
   {
      
      private var m_content:MovieClip;
      
      private var m_btnQueDing:F_button;
      
      private var m_btnGuanBi:F_button;
      
      private var m_txtRenWuMingZi1:F_label;
      
      private var m_textDescribe:F_label;
      
      private var m_mcFunctionDescribe:MovieClip;
      
      private var m_rewardItemVec:Vector.<F_absGrid>;
      
      private var m_data:MissionData;
      
      private var m_origionRewardX:Number;
      
      private var m_Xoffset:Number;
      
      private var m_confirmOrigionY:Number;
      
      private var m_textNationReward:F_label;
      
      private var m_isShowNationTask:Boolean;
      
      private var m_showReward:F_absGrid;
      
      public function MissionCompletePanel()
      {
         super();
         this.layer = 10;
         this.hasMask = true;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initName();
         pushMovingObject(m_mainView);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewTask";
         mainViewClass = "Fla_TaskReward_Mc";
         hasMask = false;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc1_:int = 0;
         var _loc2_:MissionData = null;
         super.updateWhenShow();
         if(MissionModule.getInstance().stateData.isShowNationTask)
         {
            m_mainView.play();
            this.showNationData(MissionModule.getInstance().stateData.nationTaskInfo,MissionModule.getInstance().stateData.nationTaskReward);
            DelayManage.getInstance().doDelay(2000,requestNow);
         }
         else if(MissionModule.getInstance().stateData.isCurrentShowTaskComplete)
         {
            _loc1_ = MissionModule.getInstance().stateData.taskInfoId;
            _loc2_ = DataMissionControl.getInstance().getMissionData(_loc1_);
            if(!_loc2_)
            {
               throw new Error("没有任务数据！id为" + _loc1_);
            }
            if(!_loc2_.notGetReward)
            {
               m_mainView.play();
               this.showData(_loc2_);
            }
            else
            {
               this.hide();
               PromptControl.getInstance().debugText("特殊的不用领奖的任务被完成");
            }
         }
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_content = m_mainView;
         m_btnQueDing = new F_button(m_content["fla_btnQueDing"] as SimpleButton);
         m_confirmOrigionY = m_btnQueDing.y;
         m_btnGuanBi = new F_button(m_content["fla_btnGuanBi"] as SimpleButton);
         m_txtRenWuMingZi1 = new F_label(m_content["fla_txtRenWuMingZi1"] as TextField);
         m_mcFunctionDescribe = m_content["fla_mcFunctionDescribe"] as MovieClip;
         m_textNationReward = new F_label(m_content["fla_textNationReward"]);
         m_textDescribe = new F_label(m_content["fla_mcFunctionDescribe"]["fla_textDescribe"] as TextField);
         this.m_rewardItemVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_rewardItemVec.push(new F_absGrid(_loc1_,m_content["fla_mcRewardItem" + _loc1_]));
            _loc1_++;
         }
         m_btnQueDing.addEventListener("click",onClick);
         m_btnGuanBi.addEventListener("click",onClose);
      }
      
      public function refresh() : void
      {
         if(staticCFG.currentFightArea != 0)
         {
            this.hide();
            return;
         }
         if(MissionModule.getInstance().stateData.isInfoPanelOpen)
         {
            if(MissionModule.getInstance().stateData.isShowNationTask || MissionModule.getInstance().stateData.isCurrentShowTaskComplete)
            {
               if(isPopUp == false)
               {
                  this.show();
               }
               return;
            }
         }
         this.hide();
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      private function onFlyReward() : void
      {
         var _loc2_:int = 0;
         var _loc1_:NewTaskOneReward = null;
         if(this.m_data && !this.m_data.notGetReward)
         {
            Send.sendGetMissionReward(m_data.lineId,m_data.taskId);
            _loc2_ = 0;
            while(_loc2_ < m_data.rewardArray.length)
            {
               _loc1_ = m_data.getRewardById(_loc2_);
               RewardBubbleControl.getInstance().addBubble(_loc1_.id,_loc1_.num,new Point(550,186));
               _loc2_++;
            }
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         if(m_mainView)
         {
            m_mainView.gotoAndStop(1);
         }
      }
      
      private function showData(param1:MissionData) : void
      {
         var i:int;
         var _num:int;
         var _reward:NewTaskOneReward;
         var _prop:PropBaseData;
         var _point:Point;
         var _data:MissionData = param1;
         var hideThisPanel:* = function():void
         {
            DelayManage.getInstance().doDelay(1000,requestNow);
         };
         m_isShowNationTask = false;
         if(!_data)
         {
            throw new Error("没有任务数据！");
         }
         m_data = _data;
         this.m_textDescribe.htmlText = TaskDataUtil.convertTextColor(_data.newSystemDiscribe);
         m_btnQueDing.y = this.m_confirmOrigionY;
         this.m_mcFunctionDescribe.visible = true;
         this.m_txtRenWuMingZi1.text = _data.taskName;
         _num = _data.getRewardNum();
         i = 0;
         while(i < 5)
         {
            if(_data.getRewardById(i))
            {
               this.m_rewardItemVec[i].visible = true;
               _reward = _data.getRewardById(i);
               _prop = GameData.g_propList.getProp(_reward.id);
               if(_prop)
               {
                  _prop.curHeapNum = _reward.num;
                  this.m_rewardItemVec[i].addOrUpdateIcon(_prop);
               }
               _point = m_rewardItemVec[i].content.localToGlobal(new Point(0,0));
               RewardBubbleControl.getInstance().addBubble(_data.getRewardById(i).id,_data.getRewardById(i).num,_point,1,null,hideThisPanel);
            }
            else
            {
               this.m_rewardItemVec[i].visible = false;
            }
            i = i + 1;
         }
         m_textNationReward.visible = false;
      }
      
      private function requestNow() : void
      {
         onClick();
      }
      
      private function showNationData(param1:String, param2:String) : void
      {
         var _loc3_:int = 0;
         m_isShowNationTask = true;
         m_textNationReward.visible = true;
         this.m_data = null;
         this.m_txtRenWuMingZi1.text = "国家任务";
         this.m_textDescribe.htmlText = "完成任务:" + param1 + "<br>" + "<font color=\'#ffff00\'>提高声望后可购买稀有物品<font>";
         this.m_textNationReward.htmlText = param2;
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            this.m_rewardItemVec[_loc3_].visible = false;
            _loc3_++;
         }
      }
      
      private function onClick(param1:MouseEvent = null) : void
      {
         if(this.m_data && Anniversary2Controller.instance.taskData.isSendGetTaskReward(this.m_data.taskId))
         {
            MissionModule.getInstance().closeTaskInfo();
            return;
         }
         if(this.m_data && !this.m_data.notGetReward)
         {
            Send.sendGetMissionReward(m_data.lineId,m_data.taskId);
         }
         MissionModule.getInstance().closeTaskInfo();
         if(m_isShowNationTask)
         {
            PromptControl.getInstance().autoDestroyText("完成国家任务，快去国会面板领奖吧");
         }
         if(this.m_data && this.m_data.taskId == 401)
         {
            ModuleManager.getInstance().closePanel(StaticModule.name_SoulLevelUp);
            ModuleManager.getInstance().closePanel(StaticModule.name_SoulPalace);
         }
         if(this.m_data && this.m_data.taskId == 8)
         {
            OldPlayerBackSend.request_recurrence_data();
         }
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         onClick(null);
      }
   }
}

