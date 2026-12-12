package ui.loading.base
{
   import cfg.Global;
   import data.loading.LoadingDataModel;
   import data.loading.LoadingSlotData;
   import flash.display.MovieClip;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import module.AbsModule;
   import ui.room.PKKing.PKKingControl;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.text.F_label;
   
   public class CompeteLoadingView extends AbsModule
   {
      
      private static const ENDING_TYPE:Array = [40,60];
      
      private var m_mainView:MovieClip;
      
      private var m_bar1:F_progressBar;
      
      private var m_bar2:F_progressBar;
      
      private var m_scene:F_label;
      
      private var m_bar1Text:F_label;
      
      private var m_bar2Text:F_label;
      
      private var m_playerSlot1:LoadingPlayerSlot;
      
      private var m_effBackGround:MovieClip;
      
      private var m_hasStart:Boolean;
      
      private var m_ending:int;
      
      private var m_hasSetEnemy:Boolean;
      
      private var m_enemyTimer:Timer;
      
      private var m_enemyProgress:int;
      
      public function CompeteLoadingView()
      {
         super();
         init();
      }
      
      override public function init() : void
      {
         super.init();
         loadSwf("FightLoading");
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         initUI();
      }
      
      private function initUI() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Loading_CompeteLoading") as MovieClip;
         addChild(m_mainView);
         m_bar1 = new F_progressBar(m_mainView["fla_mcProgressBar1"]);
         m_bar1Text = new F_label(m_mainView["fla_mcProgressBar1"]["fla_textProgress"]);
         m_bar2 = new F_progressBar(m_mainView["fla_mcProgressBar2"]);
         m_bar2Text = new F_label(m_mainView["fla_mcProgressBar2"]["fla_textProgress"]);
         m_bar2.nowValue = 1;
         m_bar2Text.text = "1/100";
         m_scene = new F_label(m_mainView["fla_txtScene"]);
         m_playerSlot1 = new LoadingPlayerSlot(m_mainView["fla_mcPlayerSlot1"],true);
         m_playerSlot1.setNationIconPosition(-30,-20);
         m_effBackGround = m_mainView["fla_mcEffBackGround"];
         m_effBackGround.gotoAndStop(1);
         onProgress(0);
      }
      
      override public function onProgress(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(!m_isComplete)
         {
            return;
         }
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_ending - 1)
         {
            _loc3_ += ENDING_TYPE[_loc2_];
            _loc2_++;
         }
         m_progress = int(_loc3_ + ENDING_TYPE[m_ending - 1] * param1 / 1000);
         m_bar1.nowValue = m_progress;
         m_bar1Text.text = m_progress + "/100";
      }
      
      public function setSceneName(param1:String) : void
      {
         m_scene.text = param1;
      }
      
      public function start() : void
      {
         var _loc1_:Vector.<LoadingSlotData> = undefined;
         trace("CompeteLoading START");
         if(!m_hasStart)
         {
            _loc1_ = LoadingDataModel.getInstance().getSlotList();
            m_playerSlot1.update(_loc1_[0]);
            m_hasStart = true;
            m_scene.text = "";
            if(!m_enemyTimer)
            {
               m_enemyProgress = 1;
               m_enemyTimer = new Timer(1000);
               m_enemyTimer.addEventListener("timer",onEnemyTimer);
               m_enemyTimer.start();
            }
         }
      }
      
      private function onEnemyTimer(param1:TimerEvent) : void
      {
         if(!m_hasSetEnemy)
         {
            if(m_enemyProgress < 80)
            {
               m_enemyProgress = m_enemyProgress + 1;
            }
            m_bar2.nowValue = m_enemyProgress;
            m_bar2Text.text = m_enemyProgress + "/100";
         }
      }
      
      public function setEnemy(param1:int) : void
      {
         m_hasSetEnemy = true;
         m_bar2.nowValue = param1;
         m_bar2Text.text = param1 + "/100";
         if(m_enemyTimer)
         {
            m_enemyTimer.stop();
            m_enemyTimer.removeEventListener("timer",onEnemyTimer);
            m_enemyTimer = null;
         }
         initDan();
      }
      
      public function stop() : void
      {
         trace("CompeteLoading STOP");
         this.m_hasStart = false;
         m_hasSetEnemy = false;
         PKKingControl.getInstance().removeDanMovieRes();
      }
      
      public function setEnding(param1:int) : void
      {
         trace("CompeteLoading setEnding:",param1);
         m_ending = param1;
      }
      
      private function initDan() : void
      {
         var _loc1_:MovieClip = PKKingControl.getInstance().danMovieRes;
         if(_loc1_)
         {
            _loc1_.scaleX = 1;
            _loc1_.scaleY = 1;
            _loc1_.y = 370;
            _loc1_.x = (Global.g_Stage.width - _loc1_.width) / 2;
            m_mainView.addChild(_loc1_);
         }
      }
   }
}

