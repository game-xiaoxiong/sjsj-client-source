package func.hell.hellMission
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapData;
   import func.hell.hellMap.protocal.HellMapSend;
   import func.hell.hellMission.data.HellMissionData;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_txtTimer;
   import utils.DateManage;
   
   public class HellMissionTask extends CommonWindow
   {
      
      private const SELECTABLE_ITEM:int = 5;
      
      private const SELECTED_ITEM:int = 3;
      
      private var m_selectableList:Vector.<HellMissionSelectableItem>;
      
      private var m_selectedList:Vector.<HellMissionSelectedItem>;
      
      private var m_timer:F_txtTimer;
      
      private var m_refreshButton:HellMissionRefreshButton;
      
      private var m_txtProgress:F_label;
      
      private var m_soulBitmap:ResetBitmap;
      
      private var m_curSoul:int;
      
      public function HellMissionTask(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_selectableList = new Vector.<HellMissionSelectableItem>();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_selectableList.push(new HellMissionSelectableItem(m_mainView["fla_mcSelectableItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_selectedList = new Vector.<HellMissionSelectedItem>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_selectedList.push(new HellMissionSelectedItem(m_mainView["fla_mcSelectedItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_timer = new F_txtTimer(m_mainView["fla_txtTimeCounter"] as TextField);
         m_timer.stopDescribe = "可刷新";
         m_refreshButton = new HellMissionRefreshButton(m_mainView["fla_mcRerefshButton"] as MovieClip);
         m_txtProgress = new F_label(m_mainView["fla_txtProgressToday"] as TextField);
         m_soulBitmap = new ResetBitmap();
         m_mainView.addChildAt(m_soulBitmap,0);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HellMissionRes";
         mainViewClass = "SJ_HellMission_Task";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         updateWhenMainDataChange();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc3_:HellMissionData = null;
         var _loc5_:HellMissionSelectableItem = null;
         var _loc4_:HellMissionSelectedItem = null;
         super.updateWhenMainDataChange();
         var _loc1_:HellMapData = HellMapControl.getInstance().funcData;
         if(_loc1_.isReady == false)
         {
            return;
         }
         this.startTimer();
         var _loc2_:int = 0;
         for each(_loc3_ in _loc1_.selectableList)
         {
            if(_loc2_ >= m_selectableList.length)
            {
               break;
            }
            _loc5_ = m_selectableList[_loc2_];
            _loc5_.reset(_loc3_);
            _loc2_++;
         }
         while(_loc2_ < m_selectableList.length)
         {
            m_selectableList[_loc2_].reset(null);
            _loc2_++;
         }
         _loc2_ = 0;
         for each(_loc3_ in _loc1_.selectedList)
         {
            if(_loc2_ >= m_selectedList.length)
            {
               break;
            }
            _loc4_ = m_selectedList[_loc2_];
            _loc4_.reset(_loc3_);
            _loc2_++;
         }
         while(_loc2_ < m_selectedList.length)
         {
            m_selectedList[_loc2_].reset(null);
            _loc2_++;
         }
         m_txtProgress.text = "今日进度：" + _loc1_.finishedCount + "/20";
         m_refreshButton.resetLeftTimes();
      }
      
      private function startTimer() : void
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = HellMapControl.getInstance().funcData.refreshStamp;
         if(_loc1_ > _loc2_)
         {
            m_timer.start(_loc1_);
            m_refreshButton.visible = true;
         }
         else
         {
            onCoolDown();
         }
      }
      
      private function onCoolDown(param1:Event = null) : void
      {
         m_refreshButton.visible = false;
         HellMapSend.request_hell_map_refresh_task(1);
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      override protected function abs_addInit() : void
      {
         super.abs_addInit();
         this.startTimer();
         m_timer.addEventListener("complete",onCoolDown);
      }
      
      override protected function abs_removeInit() : void
      {
         super.abs_removeInit();
         m_timer.removeEventListener("complete",onCoolDown);
         m_timer.stop();
      }
   }
}

