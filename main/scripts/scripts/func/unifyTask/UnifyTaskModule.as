package func.unifyTask
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import cookie.CacheData;
   import data.Adventure.AdventureModel;
   import func.kingdom.KingdomModule;
   import func.kingdom.KingdomStoryControl;
   import func.mission.MissionModule;
   import ui.loading.FightLoadingControl;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import utils.DateManage;
   
   public class UnifyTaskModule
   {
      
      private static var m_instance:UnifyTaskModule;
      
      public static const BEFORE_LIBERATE:int = 500017;
      
      public static const FIRST_LIBERATE:int = 500018;
      
      public static const RAN_STORY_START:int = 500019;
      
      public static const RAN_STORY_END:int = 500028;
      
      public static const HUNTER_LEGENT:int = 500038;
      
      public static const BEFORE_KILL_GHOST_TREE:int = 500039;
      
      public static const FIRST_KILL_GHOST_TREE:int = 500040;
      
      public static const ACTIVITY_TENGUSTORY_END:int = 500041;
      
      public static const GHOST_ATTACK_NIGHT:int = 500054;
      
      public static const GHOST_ATTACK_DAY:int = 500055;
      
      private var m_dialogIndex:int;
      
      private var m_callback:Function;
      
      private var m_recoverList:Array = [0];
      
      private var m_restCount:int;
      
      public const ADVENTURE_LIST:Array = [198201];
      
      private var m_recoverReward:int = -1;
      
      private var m_recoverPanel:UnifyRecoverPanel;
      
      private var m_dailyTalk:int;
      
      private var m_index:int = -1;
      
      public function UnifyTaskModule()
      {
         super();
      }
      
      public static function getInstance() : UnifyTaskModule
      {
         if(!m_instance)
         {
            m_instance = new UnifyTaskModule();
         }
         return m_instance;
      }
      
      public function resetRecoverList() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = AdventureModel.getInstance().clearList;
         m_restCount = 0;
         _loc2_ = 0;
         while(_loc2_ < ADVENTURE_LIST.length)
         {
            if(ADVENTURE_LIST[_loc2_] == 0 || _loc1_[ADVENTURE_LIST[_loc2_]] != null)
            {
               m_recoverList[_loc2_] = 1;
            }
            else
            {
               m_recoverList[_loc2_] = 0;
               m_restCount = m_restCount + 1;
            }
            _loc2_++;
         }
         this.refreshRecoverPanel();
         KingdomModule.getInstance().update();
      }
      
      public function getRecoverList() : Array
      {
         return m_recoverList;
      }
      
      public function get restRecoverCount() : int
      {
         return this.m_restCount;
      }
      
      public function set recoverReward(param1:int) : void
      {
         m_recoverReward = param1;
      }
      
      public function get recoverReward() : int
      {
         return m_recoverReward;
      }
      
      public function openRecoverPanel() : void
      {
         if(!m_recoverPanel)
         {
            m_recoverPanel = new UnifyRecoverPanel();
         }
         if(!m_recoverPanel.isPopUp)
         {
            m_recoverPanel.show();
         }
      }
      
      public function refreshRecoverPanel() : void
      {
         if(m_recoverPanel && m_recoverPanel.isPopUp)
         {
            m_recoverPanel.refresh();
         }
      }
      
      public function closeRecoverPanel() : void
      {
         if(m_recoverPanel && m_recoverPanel.isPopUp)
         {
            m_recoverPanel.hide();
         }
      }
      
      public function showRecoverDialog() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_recoverList.length)
         {
            if(m_recoverList[_loc1_] != 0)
            {
               return false;
            }
            _loc1_++;
         }
         showStoryDialog_Before_Liberate();
         return true;
      }
      
      public function showDialog(param1:int, param2:Boolean = false, param3:Function = null) : void
      {
         m_callback = param3;
         MissionModule.getInstance().taskListVisible = false;
         Global.g_LocalEvents.addEventListener("STORY_OVER",onStoryOver);
         m_dialogIndex = param1;
         if(param2)
         {
            FightLoadingControl.getInstance().type = 1;
            FightLoadingControl.getInstance().start(fightLoadingComplete);
         }
         else
         {
            NewStoryModule.getInstance().startStory(m_dialogIndex);
         }
      }
      
      private function fightLoadingComplete() : void
      {
         NewStoryModule.getInstance().startStory(m_dialogIndex);
      }
      
      private function onStoryOver(param1:NewStoryEvent) : void
      {
         var _loc2_:int = 0;
         if(staticCFG.currentFightArea == 0)
         {
            MissionModule.getInstance().taskListVisible = true;
            Global.g_LocalEvents.removeEventListener("STORY_OVER",onStoryOver);
            if(m_callback != null)
            {
               m_callback();
            }
            _loc2_ = int(param1.Parameter);
            if(_loc2_ == 500018)
            {
               KingdomStoryControl.getInstance().showDinosaurStory();
            }
         }
      }
      
      public function showStoryDialog_AfterLiberate(param1:Boolean = false) : void
      {
      }
      
      public function showStroy_Activity_End() : void
      {
         showDialog(500041,false);
      }
      
      public function showStoryDialog_DailyFromButton() : void
      {
         showDialog(500019 + (500028 - 500019) * Math.random());
      }
      
      public function showStoryDialog_CatchSeal() : void
      {
         showDialog(500028);
         PromptControl.getInstance().debugText("神秘少女藏了七个东西在到处！！！");
         CacheData.getInstance().catchSealTime = DateManage.getInstance().getTime().time / 1000;
      }
      
      public function showStoryDialog_Before_Liberate() : void
      {
         showDialog(500017,false);
      }
      
      public function showStoryDialog_Secret_Girl() : void
      {
         showDialog(500018,false,KingdomModule.getInstance().requestAllData);
      }
      
      public function showStoryDialog_Activity_Start() : void
      {
         showDialog(500038,false,null);
      }
      
      public function getPassedTimeAsDay(param1:int) : int
      {
         var _loc2_:int = param1 / 86400;
         var _loc3_:int = DateManage.getInstance().getCheckedTime().time / 86400000;
         return _loc3_ - _loc2_;
      }
      
      public function receiveInfo(param1:int, param2:int, param3:Array) : void
      {
         m_recoverReward = param1;
         this.refreshRecoverPanel();
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function set index(param1:int) : void
      {
         m_index = param1;
      }
      
      public function requestEnterOnePass(param1:int) : void
      {
         if(param1 >= 0 && param1 < ADVENTURE_LIST.length)
         {
            m_index = param1;
            requestChoice();
         }
      }
      
      public function requestChoice() : void
      {
         var _loc1_:UnifyRecoverHint = new UnifyRecoverHint(m_index);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      public function enterPass() : void
      {
         RoomControl.getInstance().requestAccessToOnePass(ADVENTURE_LIST[m_index]);
      }
      
      public function cancelPass() : void
      {
      }
      
      public function checkSpecialAnimation() : void
      {
      }
   }
}

