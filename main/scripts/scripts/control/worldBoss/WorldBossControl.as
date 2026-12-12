package control.worldBoss
{
   import cfg.Global;
   import cfg.staticCFG;
   import data.GameData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import func.nation.UnitedNationsModule;
   import module.AbsModule;
   import net.protocol.worldBoss.Send;
   import ui.loading.FightLoadingControl;
   import ui.newGuide.NewGuideControl;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import ui.uiLoad.ModuleLoadControl;
   import ui.worldBoss.WorldBossItem;
   import ui.worldBoss.WorldBossPanel;
   import utils.CommonUtils;
   
   public class WorldBossControl extends AbsModule
   {
      
      public static const WORLD_BOSS_HP:int = 5204399;
      
      private static var g_instance:WorldBossControl;
      
      private var m_data:WorldBossData;
      
      private var m_boss:WorldBossItem;
      
      private var m_timer:Timer;
      
      private var m_hpRefreshTimer:Timer;
      
      private var m_timeRefreshTimer:Timer;
      
      private var m_disappearTime:int = 200;
      
      private var m_bagPosition:Point;
      
      private var m_appearTimeDelay:int;
      
      private var m_bossPanel:WorldBossPanel;
      
      public function WorldBossControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("WorldBossControl是单例");
         }
         m_data = new WorldBossData();
         m_appearTimeDelay = CommonUtils.getRandomInRange(0,60);
         PromptControl.getInstance().debugText("世界Boss延迟" + m_appearTimeDelay + "秒出现");
      }
      
      public static function getInstance() : WorldBossControl
      {
         if(g_instance == null)
         {
            g_instance = new WorldBossControl();
         }
         return g_instance;
      }
      
      public function openBossPanel() : void
      {
         getBossInfo();
         m_bossPanel.show();
      }
      
      private function initXml() : void
      {
         var _loc2_:Object = null;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propWorldBossDrop");
         _loc2_ = _loc1_[1];
         m_disappearTime = int(_loc2_["time"]);
      }
      
      public function get disappearTime() : int
      {
         return this.m_disappearTime;
      }
      
      public function receiveBossHP(param1:int) : void
      {
         this.m_data.currentHP = param1;
         this.refresh();
      }
      
      public function receiveAppearTime(param1:int, param2:int, param3:int, param4:int) : void
      {
         PromptControl.getInstance().debugText("收到世界boss的时间信息:是否结束:" + param1 + "_startTime:" + param2 + "_endTime:" + param3 + "_hp:" + param4);
         this.m_data.isFinish = param1 == 1;
         this.m_data.appearTime = param2 + m_appearTimeDelay;
         this.m_data.endTime = param3;
         var _loc5_:int = this.m_data.currentHP;
         this.m_data.currentHP = param4;
         this.refresh();
      }
      
      public function requestWorldBossReward() : void
      {
      }
      
      public function get bossData() : WorldBossData
      {
         return this.m_data;
      }
      
      public function receiveEnterWorldBossScene() : void
      {
         PromptControl.getInstance().debugText("收到进入世界boss场景");
         ModuleLoadControl.getInstance().onComplete(this);
         ModuleLoadControl.getInstance().closeView();
      }
      
      public function getBossInfo() : void
      {
         if(!m_bossPanel)
         {
            m_bossPanel = new WorldBossPanel();
         }
         this.requestGetWorldBossTime();
         PromptControl.getInstance().debugText("请求世界boss进入时间");
         Send.sendGetNextEnterTime();
      }
      
      public function setBoss(param1:MovieClip, param2:MovieClip) : void
      {
         PromptControl.getInstance().debugText("加载世界boss完毕");
         m_boss = new WorldBossItem(param1,param2);
         if(GameData.g_isClassicMode)
         {
            m_boss.hide();
         }
         m_boss.addEventListener("MOUSE_CLICK",onClick);
         this.requestGetWorldBossTime();
         PromptControl.getInstance().debugText("请求世界boss进入时间");
         Send.sendGetNextEnterTime();
      }
      
      private function requestGetWorldBossTime() : void
      {
         PromptControl.getInstance().debugText("请求世界boss时间");
         Send.sendGetWorldBossTime();
      }
      
      public function onClick(param1:Event) : void
      {
         if(this.m_data.enterLastTime > 0)
         {
            PromptControl.getInstance().autoDestroyText("战鬼王已经发狂，连续作战会有危险，请先休息一会儿再战");
         }
         else
         {
            if(UnitedNationsModule.getInstance().priData[1] == 0)
            {
               PromptControl.getInstance().debugText("请先加入一个国家再与战鬼王作战。");
               UnitedNationsModule.getInstance().openPanel();
               return;
            }
            FightLoadingControl.getInstance().type = 1;
            FightLoadingControl.getInstance().start(fightLoadingComplete);
         }
      }
      
      private function fightLoadingComplete() : void
      {
         this.requestEnterPass();
         PromptControl.getInstance().debugText("战斗美术资源加载成功");
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         ModuleLoadControl.getInstance().target = this;
         ModuleLoadControl.getInstance().openView();
      }
      
      private function requestEnterPass() : void
      {
         PromptControl.getInstance().debugText("请求进入世界boss场景");
         Send.sendEnterWorldBossScene();
      }
      
      public function onSwitchMap(param1:GameEvent) : void
      {
         PromptControl.getInstance().debugText("跳转场景成功");
         if(staticCFG.currentFightArea == 8)
         {
            ModuleLoadControl.getInstance().onComplete(this);
            ModuleLoadControl.getInstance().closeView();
            Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
         }
      }
      
      public function refresh() : void
      {
         if(this.m_data.isAppear)
         {
            if(!GameData.g_isClassicMode)
            {
               TopButtonControl.getInstance().addDynamicBtn(77);
            }
         }
         else if(!GameData.g_isClassicMode)
         {
            TopButtonControl.getInstance().removeDynamicButton(77);
         }
         if(!GameData.g_isClassicMode)
         {
            if(this.m_bossPanel)
            {
               this.m_boss = this.m_bossPanel.getBossPanel();
            }
         }
         if(!this.m_boss)
         {
            this.removeHPTimer();
            this.creatTimeRefreshTimer();
            this.resetTimer();
            return;
         }
         if(NewGuideControl.getInstance().isInGuide())
         {
            m_boss.hide();
            Global.g_LocalEvents.addEventListener("NEW_GUIDE_OVER",onNewGuideOver);
            return;
         }
         if(this.m_data.isAppear)
         {
            this.creatHPTimer();
            this.removeTimeRefreshTimer();
            if(m_boss)
            {
               m_boss.appear();
               m_boss.setHP(this.m_data.currentHP);
            }
         }
         else
         {
            this.removeHPTimer();
            this.creatTimeRefreshTimer();
            if(m_boss)
            {
               m_boss.hide();
            }
            this.resetTimer();
         }
      }
      
      private function onNewGuideOver(param1:LocalEvent) : void
      {
         this.refresh();
      }
      
      private function resetTimer() : void
      {
         if(this.m_timer)
         {
            this.m_timer.removeEventListener("timerComplete",onTimerComplete);
            this.m_timer.stop();
            this.m_timer = null;
         }
         var _loc1_:int = this.m_data.nextTime;
         if(_loc1_ < 0)
         {
            return;
         }
         if(_loc1_ < 2)
         {
            _loc1_ = 2;
         }
         this.m_timer = new Timer(_loc1_ * 1000,1);
         this.m_timer.start();
         this.m_timer.addEventListener("timerComplete",onTimerComplete);
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         this.refresh();
      }
      
      public function getShowReward(param1:Boolean) : void
      {
         this.m_data.isFinish = true;
         this.refresh();
      }
      
      private function creatHPTimer() : void
      {
         var _loc1_:int = 0;
         if(!this.m_hpRefreshTimer)
         {
            _loc1_ = 10000;
            this.m_hpRefreshTimer = new Timer(_loc1_,0);
            this.m_hpRefreshTimer.start();
            this.m_hpRefreshTimer.addEventListener("timer",onHPRefresh);
         }
      }
      
      private function removeHPTimer() : void
      {
         if(this.m_hpRefreshTimer)
         {
            this.m_hpRefreshTimer.removeEventListener("timer",onHPRefresh);
            this.m_hpRefreshTimer.stop();
            this.m_hpRefreshTimer = null;
         }
      }
      
      private function creatTimeRefreshTimer() : void
      {
         var _loc1_:int = 0;
         if(!this.m_timeRefreshTimer)
         {
            _loc1_ = 60000;
            this.m_timeRefreshTimer = new Timer(_loc1_,0);
            this.m_timeRefreshTimer.start();
            this.m_timeRefreshTimer.addEventListener("timer",onHPRefresh);
         }
      }
      
      private function removeTimeRefreshTimer() : void
      {
         if(this.m_timeRefreshTimer)
         {
            this.m_timeRefreshTimer.removeEventListener("timer",onHPRefresh);
            this.m_timeRefreshTimer.stop();
            this.m_timeRefreshTimer = null;
         }
      }
      
      private function onHPRefresh(param1:TimerEvent) : void
      {
         this.requestGetWorldBossTime();
      }
      
      public function setBagPosition(param1:Point) : void
      {
         m_bagPosition = param1;
      }
      
      public function get bagPosition() : Point
      {
         return this.m_bagPosition;
      }
      
      public function get enterLastTime() : int
      {
         return this.m_data.enterLastTime;
      }
      
      public function receiveNextEnterTime(param1:int) : void
      {
         this.m_data.enterTime = param1;
      }
   }
}

