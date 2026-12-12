package func.anniversary2.history
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.anniversary2.Anniversary2Controller;
   import func.expedTreeman.task.ExpedTreeTaskData;
   import func.mission.MissionModule;
   import net.protocol.anniversary2.Anniversary2Send;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.WindowPage;
   import utils.CommonUtils;
   import wx.events.ItemClickEvent;
   
   public class HistoryTask extends WindowPage
   {
      
      private var m_selectItems:Vector.<F_button>;
      
      private var m_btnTabs:F_tabBar;
      
      private var m_mcOpenHint:MovieClip;
      
      private var m_txtHint:F_label;
      
      private var m_btnGet:F_button;
      
      private var m_mcHasGet:MovieClip;
      
      private var m_vecMCComp:Vector.<MovieClip>;
      
      private var m_vecHeadHoder:Vector.<MovieClip>;
      
      private var m_vecSign:Vector.<MovieClip>;
      
      private var m_iTaskId:int;
      
      private var m_vecPlaceNames:Vector.<TextField>;
      
      private var m_gridVec:Vector.<HistoryTaskGrid>;
      
      public function HistoryTask(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         var _loc1_:HistoryTaskGrid = null;
         var _loc3_:int = 0;
         var _loc5_:F_absGrid = null;
         var _loc4_:PropBaseData = null;
         this.m_gridVec = new Vector.<HistoryTaskGrid>();
         _loc3_ = 0;
         while(_loc3_ < 10)
         {
            _loc1_ = new HistoryTaskGrid(_loc3_,m_content["fla_mcPass" + _loc3_]);
            this.m_gridVec.push(_loc1_);
            _loc3_++;
         }
         var _loc2_:Array = Anniversary2Controller.instance.taskData.ALL_TASK_REWARD;
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc5_ = new F_absGrid(_loc3_,m_content["fla_mcGrid" + _loc3_]);
            _loc4_ = GameData.g_propList.getProp(_loc2_[_loc3_][0]);
            _loc4_.curHeapNum = int(_loc2_[_loc3_][1]);
            _loc5_.addOrUpdateIcon(_loc4_);
            _loc3_++;
         }
         m_btnGet = new F_button(m_content["fla_btnGet"]);
         m_btnGet.addEventListener("click",onGetReward);
         m_mcHasGet = m_content["fla_mcGeted"];
         updateData();
      }
      
      override public function addInit() : void
      {
      }
      
      override public function removeInit() : void
      {
      }
      
      protected function onItemClick(param1:ItemClickEvent) : void
      {
         var _loc2_:int = int(param1.index);
         var _loc3_:ExpedTreeTaskData = Anniversary2Controller.instance.taskData.getTaskDataByIndex(_loc2_);
         if(_loc3_.rewardStatus >= 1)
         {
            return;
         }
         if(!Anniversary2Controller.instance.showStory(_loc2_,onCallBack))
         {
            MissionModule.getInstance().showTaskInfo(_loc3_.subTask.id);
         }
         else
         {
            m_iTaskId = _loc3_.subTask.id;
         }
      }
      
      private function onCallBack() : void
      {
         MissionModule.getInstance().showTaskInfo(m_iTaskId);
      }
      
      public function updateData() : void
      {
         var _loc1_:HistoryTaskGrid = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_gridVec.length)
         {
            _loc1_ = this.m_gridVec[_loc2_];
            _loc1_.setData();
            _loc2_++;
         }
         var _loc3_:int = Anniversary2Controller.instance.taskData.allTaskRewardTate;
         m_mcHasGet.visible = false;
         m_btnGet.enabled = false;
         switch(_loc3_)
         {
            case 0:
               m_btnGet.enabled = true;
               break;
            case 1:
               m_mcHasGet.visible = true;
         }
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         if(!CommonUtils.checkBagEnoughWithNum(1,0))
         {
            PromptControl.getInstance().autoDestroyText("背包格子不够，整理背包再来哦");
            return;
         }
         if(!CommonUtils.checkBagEnoughWithNum(0,1))
         {
            PromptControl.getInstance().autoDestroyText("装扮屋格子不够，整理装扮屋再来哦");
            return;
         }
         Anniversary2Send.requestAllTaskReward();
      }
      
      override public function refresh(param1:int) : void
      {
         if(m_content == null)
         {
            return;
         }
         updateData();
      }
   }
}

