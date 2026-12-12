package func.kingdom
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import cookie.CacheData;
   import func.kingdom.data.KingdomDataControl;
   import func.mission.DataMissionControl;
   import func.mission.MissionModule;
   import func.weddingSnow.WeddingSnowControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.loading.FightLoadingControl;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import utils.DateManage;
   
   public class KingdomStoryControl
   {
      
      private static var g_instance:KingdomStoryControl;
      
      public static const TYPE_PUMPKIN:int = 0;
      
      private static const STORYID_PUMPKIN1:int = 500038;
      
      private static const STORYID_PUMPKIN2:int = 500069;
      
      private var m_type:int;
      
      private var m_callback:Function;
      
      private var m_dialogIndex:int;
      
      public function KingdomStoryControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initParam();
      }
      
      public static function getInstance() : KingdomStoryControl
      {
         if(!g_instance)
         {
            g_instance = new KingdomStoryControl();
         }
         return g_instance;
      }
      
      private function initParam() : void
      {
      }
      
      public function startStory(param1:int) : void
      {
         m_type = param1;
         switch(param1)
         {
            case 0:
               showDialog(500038,false,openRewardPanel);
         }
      }
      
      private function openRewardPanel(param1:NewStoryEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("STORY_OVER",m_callback);
      }
      
      public function showDialog(param1:int, param2:Boolean = false, param3:Function = null) : void
      {
         m_callback = param3;
         MissionModule.getInstance().taskListVisible = false;
         Global.g_LocalEvents.addEventListener("STORY_OVER",showDialogEnd);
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
      
      private function showDialogEnd(param1:NewStoryEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("STORY_OVER",showDialogEnd);
         if(m_callback != null)
         {
            m_callback();
            m_callback = null;
         }
      }
      
      private function fightLoadingComplete() : void
      {
         NewStoryModule.getInstance().startStory(m_dialogIndex);
      }
      
      public function showDinosaurStory() : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:int = int(CacheData.getInstance().activityStart);
         var _loc1_:Number = Number(DateManage.getFutureDay(4).dateUTC);
         if(_loc2_ == _loc1_)
         {
            return;
         }
         if(KingdomDataControl.m_ifAllRecover)
         {
            onPlayeStory(500038);
            _loc3_ = Number(DateManage.getFutureDay(4).dateUTC);
            CacheData.getInstance().activityStart = _loc3_;
         }
      }
      
      private function showExplorePanel(param1:int) : void
      {
         var _loc2_:Number = NaN;
         if(param1 == 2147483647)
         {
            WeddingSnowControl.getInstance().openPanel(1);
         }
         if(param1 == 2)
         {
            _loc2_ = Number(DateManage.getFutureDay(4).dateUTC);
            CacheData.getInstance().activityStart = _loc2_;
         }
      }
      
      private function onStoryOver(param1:NewStoryEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         Global.g_LocalEvents.removeEventListener("STORY_OVER",onStoryOver);
         switch(_loc2_ - 500038)
         {
            case 0:
               break;
            case 2:
               onEnterSea();
         }
      }
      
      private function onShowMovieEnd(param1:String) : void
      {
         var _loc2_:String = param1;
         if("FaZhen" === _loc2_)
         {
            onPlayeStory(500038);
         }
      }
      
      private function onPlayeStory(param1:int) : void
      {
         Global.g_LocalEvents.addEventListener("STORY_OVER",onStoryOver);
         NewStoryModule.getInstance().startStory(param1);
      }
      
      public function openSeaTownStory() : void
      {
         if(!DataMissionControl.getInstance().getTaskIsComp(515))
         {
            onPlayeStory(500070);
         }
      }
      
      private function onEnterSea() : void
      {
      }
      
      private function enterBattle() : void
      {
         RoomControl.getInstance().requestAccessToOnePass(212001);
      }
      
      private function onEnterBattle() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         _loc2_ = "是否要到卧龙塔看热闹？";
         _loc1_ = new PromptMsgCanCallBack(_loc2_,"提示",1);
         _loc1_.yesCallBack = enterHuanYiBattle;
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      public function enterHuanYiBattle() : void
      {
         RoomControl.getInstance().requestAccessToOnePass(213001);
      }
   }
}

