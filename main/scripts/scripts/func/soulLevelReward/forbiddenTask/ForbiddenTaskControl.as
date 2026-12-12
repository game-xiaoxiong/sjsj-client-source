package func.soulLevelReward.forbiddenTask
{
   import flash.display.MovieClip;
   import func.soulLevelReward.SoulLevelRewardModule;
   import func.specialReward.SpecialRewardControl;
   
   public class ForbiddenTaskControl
   {
      
      private static var g_instance:ForbiddenTaskControl;
      
      private var m_taskArr:Array;
      
      private var m_rewardStatus:int;
      
      private var m_panel:ForbiddenTaskPanel;
      
      public function ForbiddenTaskControl()
      {
         super();
         initData();
      }
      
      public static function getInstance() : ForbiddenTaskControl
      {
         if(!g_instance)
         {
            g_instance = new ForbiddenTaskControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         m_taskArr = [];
         ForbiddenCallback.initRegesters();
         ForbiddenSend.requestData();
      }
      
      public function getTaskStatus(param1:int) : int
      {
         return m_taskArr[param1];
      }
      
      public function get rewardStatus() : int
      {
         return m_rewardStatus;
      }
      
      public function receiveTaskInfo(param1:Array, param2:int) : void
      {
         var _loc3_:int = 0;
         m_taskArr = param1;
         m_rewardStatus = param2;
         var _loc4_:Boolean = true;
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            if(int(m_taskArr[_loc3_]) == 0)
            {
               _loc4_ = false;
               break;
            }
            _loc3_++;
         }
         if(_loc4_)
         {
            m_rewardStatus += 1;
         }
         else
         {
            m_rewardStatus = 0;
         }
         if(this.resetSpecialNum() == 0 && SoulLevelRewardModule.getInstance().resetSpecialNum() == 0)
         {
            SpecialRewardControl.getInstance().updateCount(15,0);
         }
         this.updatePanel();
      }
      
      public function resetSpecialNum() : int
      {
         if(m_rewardStatus == 1)
         {
            SpecialRewardControl.getInstance().updateCount(15,1,2);
            return 1;
         }
         return 0;
      }
      
      public function requestGetReward() : void
      {
         ForbiddenSend.requestReward();
      }
      
      public function initPanel(param1:MovieClip) : void
      {
         if(param1)
         {
            m_panel = new ForbiddenTaskPanel(param1);
         }
      }
      
      public function setPanelPopUp(param1:Boolean) : void
      {
         if(m_panel)
         {
            m_panel.isPopUp = param1;
         }
      }
      
      public function updatePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updatePanel();
         }
      }
   }
}

