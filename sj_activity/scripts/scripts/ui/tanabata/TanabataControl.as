package ui.tanabata
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.activity.ItanabataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.tanabata.TanabataModel;
   import event.ActivityEvent;
   import event.GameEvent;
   import module.AbsModule;
   import module.ActivityState;
   import module.ModuleManager;
   import net.tanabata.TanabataSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.tanabata.newExchange.NewExchange;
   import utils.DateManage;
   
   public class TanabataControl extends AbsModule implements ItanabataControl
   {
      
      private static var m_instance:TanabataControl;
      
      private var m_drumsPanel:TanabataDrums;
      
      private var m_activityState:DrumsState;
      
      private var m_preparePanel:TanabataPrepare;
      
      private var m_remind:Boolean;
      
      public var num:int;
      
      public var selectIndex:int = GameData.me.sex + 1;
      
      private var m_newExhange:NewExchange;
      
      public function TanabataControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : TanabataControl
      {
         if(!m_instance)
         {
            m_instance = new TanabataControl();
         }
         return m_instance;
      }
      
      public function registered() : void
      {
         ModuleManager.getInstance().pushModule(ItanabataControl,m_instance);
      }
      
      public function receiveActivityTime(param1:Number, param2:Number, param3:Number) : void
      {
         if(!this.m_activityState)
         {
            this.m_activityState = new DrumsState();
         }
         Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.SHOW_DRUMS));
         this.m_remind = true;
         this.m_activityState.addEventListener(ActivityEvent.ActivityPrepare,this.onPrepareDrums);
         this.m_activityState.addEventListener(ActivityEvent.ActivityStart,this.onStartDrums);
         this.m_activityState.addEventListener(ActivityEvent.ActivityEnd,this.onEndDrums);
         this.m_activityState.resetDate(param1,param2,param3);
      }
      
      public function get state() : ActivityState
      {
         return this.m_activityState;
      }
      
      private function onPrepareDrums(param1:ActivityEvent) : void
      {
         if(Boolean(this.m_drumsPanel) && Boolean(this.m_drumsPanel.isPopUp))
         {
            this.m_drumsPanel.onSwitchState();
         }
         if(!this.m_remind)
         {
            return;
         }
         if(staticCFG.currentFightArea != staticCFG.NULL_MODE)
         {
            Global.g_NetEvents.addEventListener(GameEvent.GAME_SCENETYPE_SUCCESS_CHANGE,this.onSceneTypeChange);
            return;
         }
         this.openPrepare();
      }
      
      private function onSceneTypeChange(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea == staticCFG.NULL_MODE)
         {
            Global.g_NetEvents.removeEventListener(GameEvent.GAME_SCENETYPE_SUCCESS_CHANGE,this.onSceneTypeChange);
            this.openPrepare();
         }
      }
      
      private function onStartDrums(param1:ActivityEvent) : void
      {
         if(Boolean(this.m_drumsPanel) && Boolean(this.m_drumsPanel.isPopUp))
         {
            this.m_drumsPanel.onSwitchState();
         }
         if(!this.m_remind)
         {
            return;
         }
         if(staticCFG.currentFightArea != staticCFG.NULL_MODE)
         {
            return;
         }
         this.openPrepare();
      }
      
      private function onEndDrums(param1:ActivityEvent) : void
      {
         if(Boolean(this.m_drumsPanel) && Boolean(this.m_drumsPanel.isPopUp))
         {
            this.m_drumsPanel.onSwitchState();
         }
         this.closePrepare();
         TanabataSend.getBirdResult();
      }
      
      public function updateResult() : void
      {
         if(!this.m_drumsPanel || !this.m_drumsPanel.isPopUp)
         {
            return;
         }
         this.m_drumsPanel.updateResult();
      }
      
      public function fallDown(param1:int) : void
      {
         if(!this.m_drumsPanel || !this.m_drumsPanel.isPopUp)
         {
            return;
         }
         ++this.num;
         var _loc2_:int = TanabataModel.getMagpieType(param1);
         this.m_drumsPanel.magpieFallDown(_loc2_);
      }
      
      public function openPrepare() : void
      {
         if(!this.m_activityState)
         {
            return;
         }
         if(this.m_activityState.state == ActivityState.stateNone)
         {
            return;
         }
         if(this.m_activityState.state == ActivityState.stateEnd)
         {
            return;
         }
         if(!this.m_preparePanel)
         {
            this.m_preparePanel = new TanabataPrepare();
         }
         this.m_remind = false;
         this.m_preparePanel.show();
      }
      
      public function closePrepare() : void
      {
         if(Boolean(this.m_preparePanel) && Boolean(this.m_preparePanel.isPopUp))
         {
            this.m_preparePanel.hide();
         }
      }
      
      public function openDrums() : void
      {
         var _loc1_:PromptMsgCanCallBack = null;
         if(this.m_activityState)
         {
            this.m_activityState.init();
         }
         if(!this.m_drumsPanel)
         {
            this.m_drumsPanel = new TanabataDrums();
         }
         if(this.m_activityState.state == ActivityState.stateStart || this.m_activityState.state == ActivityState.statePrepare)
         {
            this.m_remind = false;
            this.m_drumsPanel.show();
         }
         else
         {
            _loc1_ = new PromptMsgCanCallBack(this.getDrumsTip(),"提示");
            _loc1_.yesLabel = "我知道了";
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
      }
      
      public function getDrumsTip() : String
      {
         var _loc1_:Date = DateManage.getInstance().getCheckedTime();
         var _loc2_:String = "现在时间是" + _loc1_.hoursUTC + "点" + _loc1_.minutesUTC + "分。";
         if(this.m_activityState.state == ActivityState.stateNone)
         {
            return _loc2_ + "喜鹊要中午12点45才会出现哦，约定你咯！";
         }
         if(this.m_activityState.state == ActivityState.stateEnd)
         {
            return _loc2_ + "喜鹊已经飞走了，明天中午12点45再来吧！";
         }
         return _loc2_ + "喜鹊马上要飞来了，赶紧来捉喜鹊吧！";
      }
      
      public function closeDrums() : void
      {
         if(Boolean(this.m_drumsPanel) && !this.m_drumsPanel.isPopUp)
         {
            this.m_drumsPanel.hide();
         }
      }
      
      public function changeSex(param1:int) : void
      {
      }
      
      public function refreshExchangePanel(param1:int, param2:int) : void
      {
         this.updateExchange();
      }
      
      public function openExchange() : void
      {
         this.onOpenExcahngePanel();
      }
      
      public function closeExchange() : void
      {
      }
      
      public function onOpenExcahngePanel() : void
      {
         if(this.m_newExhange == null)
         {
            this.m_newExhange = new NewExchange();
         }
         if(!this.m_newExhange.isPopUp)
         {
            this.m_newExhange.show();
         }
         TanabataSend.getBirdList();
      }
      
      private function updateExchange() : void
      {
         if(this.m_newExhange == null)
         {
            return;
         }
         this.m_newExhange.updateData();
      }
   }
}

