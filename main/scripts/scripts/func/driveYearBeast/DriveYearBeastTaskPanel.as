package func.driveYearBeast
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   
   public class DriveYearBeastTaskPanel extends CommonWindow
   {
      
      private var m_content:MovieClip;
      
      private var m_btnGo:SimpleButton;
      
      private var m_btnRefresh:SimpleButton;
      
      private var m_page:int = 8;
      
      private var m_vecTask:Vector.<DriveYearBeastTaskItem>;
      
      private var tage:Boolean;
      
      public function DriveYearBeastTaskPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 350;
         m_mainView.y = 60;
         m_btnRefresh = m_mainView["fla_btnRefresh"];
         m_btnRefresh.addEventListener("click",onRefresh);
         m_vecTask = new Vector.<DriveYearBeastTaskItem>();
         _loc1_ = 0;
         while(_loc1_ < m_page)
         {
            m_vecTask.push(new DriveYearBeastTaskItem(m_mainView["fla_taskItem" + _loc1_]));
            _loc1_++;
         }
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         DriveYearBeastControl.getInstance().upCurrent(3);
      }
      
      private function onRefresh(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         if(DriveYearBeastControl.getInstance().checkAllTaskComplete())
         {
            PromptControl.getInstance().autoDestroyText("任务已经全部领取完成");
            return;
         }
         if(tage)
         {
            _loc3_ = "你还有未领取奖励的任务，确认刷新吗？";
         }
         if(DriveYearBeastControl.m_refreshNum > 2)
         {
            _loc3_ = "确定用10个元宝刷新任务列表吗？";
            var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",4,onOK);
            _loc2_.tipContent = "刷新后有可能把未领取奖励的任务刷走哦";
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         DriveYearBeastSend.requestRefreshData();
      }
      
      private function onOK() : void
      {
         DriveYearBeastSend.requestRefreshData();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:Object = null;
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < m_page)
         {
            _loc4_ = DriveYearBeastControl.getInstance().m_taskArr[_loc3_];
            if(_loc4_)
            {
               _loc2_ = DriveYearBeastControl.getInstance().getTaskCFG(_loc4_[0]);
               _loc1_ = int(_loc2_["Progress"]);
               if(_loc4_[2] == 0 && _loc4_[1] > _loc1_)
               {
                  tage = true;
               }
            }
            m_vecTask[_loc3_].update(_loc4_,_loc2_);
            _loc3_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DriveYearBeast";
         mainViewClass = "BeastTaskPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
   }
}

