package func.anniversary2
{
   import cookie.CacheData;
   import func.anniversary2.history.HistoryTask;
   import func.anniversary2.history.HistoryTaskData;
   import func.anniversary2.history.HistoryTaskDetailPanel;
   import func.anniversary2.specialmall.SpecialMall;
   import func.expedTreeman.task.ExpedTreeTaskData;
   import func.kingdom.KingdomStoryControl;
   import func.mission.MissionModule;
   import net.protocol.anniversary2.Anniversary2Send;
   import net.protocol.areavote.AreaVoteSend;
   import uiComponent.window.WindowPage;
   
   public class Anniversary2Controller
   {
      
      private static var m_instance:Anniversary2Controller;
      
      private var m_panel:Anniversary2Panel;
      
      private var m_taskPanel:HistoryTaskDetailPanel;
      
      private var m_taskData:HistoryTaskData;
      
      public function Anniversary2Controller()
      {
         super();
         AreaVoteSend.sendAreaVoteData();
         m_taskData = new HistoryTaskData();
      }
      
      public static function get instance() : Anniversary2Controller
      {
         if(m_instance == null)
         {
            m_instance = new Anniversary2Controller();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new Anniversary2Panel();
            openToPage(1);
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         test();
         MissionModule.getInstance().hideMissionListPanel();
      }
      
      public function openToPage(param1:int) : void
      {
         this.openPanel();
         m_panel.openToPage(param1);
      }
      
      public function closePanel() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
      
      public function openTaskPanel(param1:ExpedTreeTaskData) : void
      {
         if(!m_taskPanel)
         {
            m_taskPanel = new HistoryTaskDetailPanel();
         }
         m_taskPanel.m_data = param1;
         if(!m_taskPanel.isPopUp)
         {
            m_taskPanel.show();
         }
      }
      
      public function updateTask() : void
      {
         if(!m_panel)
         {
            return;
         }
         if(m_panel.isPopUp)
         {
            m_panel.refresh(3);
         }
      }
      
      public function get taskData() : HistoryTaskData
      {
         return m_taskData;
      }
      
      public function showStory(param1:int, param2:Function) : Boolean
      {
         var _loc3_:ExpedTreeTaskData = m_taskData.getTaskDataByIndex(param1);
         if(!_loc3_ || _loc3_.storyId <= 0)
         {
            return false;
         }
         if(!_loc3_.shouldShow || _loc3_.subTask.state == 1)
         {
            return false;
         }
         var _loc4_:int = int(CacheData.getInstance().getCache("EXPED_TREE_TASK_ANNIVERSARY2"));
         if(_loc4_ >= param1)
         {
            return false;
         }
         CacheData.getInstance().setCache("EXPED_TREE_TASK_ANNIVERSARY2",param1);
         KingdomStoryControl.getInstance().showDialog(_loc3_.storyId,false,param2);
         return true;
      }
      
      public function test() : void
      {
         Anniversary2Send.requestAllData();
      }
      
      public function updateSpecialMall() : void
      {
         var _loc1_:WindowPage = null;
         if(!m_panel)
         {
            return;
         }
         if(m_panel.isPopUp)
         {
            _loc1_ = m_panel.getPage(4);
            if(_loc1_)
            {
               (_loc1_ as SpecialMall).update();
            }
         }
      }
      
      public function updateHistoryTask() : void
      {
         var _loc1_:WindowPage = null;
         if(!m_panel)
         {
            return;
         }
         if(m_panel.isPopUp)
         {
            _loc1_ = m_panel.getPage(3);
            if(_loc1_)
            {
               (_loc1_ as HistoryTask).updateData();
            }
         }
      }
   }
}

