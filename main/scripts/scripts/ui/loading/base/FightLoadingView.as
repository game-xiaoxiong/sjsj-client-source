package ui.loading.base
{
   import cfg.Global;
   import control.TimeManage;
   import control.map.MapControl;
   import data.loading.LoadingDataModel;
   import data.loading.LoadingSlotData;
   import flash.display.MovieClip;
   import module.AbsModule;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.text.F_label;
   
   public class FightLoadingView extends AbsModule
   {
      
      private var m_mainView:MovieClip;
      
      private var m_bar:F_progressBar;
      
      private var m_barText:F_label;
      
      private var m_scene:F_label;
      
      private var m_playerSlot1:LoadingPlayerSlot;
      
      private var m_playerSlot2:LoadingPlayerSlot;
      
      private var m_effBackGround:MovieClip;
      
      private var m_myProgress:int = 0;
      
      private var m_enemyProgress:int = 0;
      
      public function FightLoadingView()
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
      
      public function initUI() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Loading_FightLoading") as MovieClip;
         addChild(m_mainView);
         m_bar = new F_progressBar(m_mainView["fla_mcProgressBar"]);
         m_barText = new F_label(m_mainView["fla_mcProgressBar"]["fla_textProgress"]);
         m_scene = new F_label(m_mainView["fla_txtScene"]);
         m_playerSlot1 = new LoadingPlayerSlot(m_mainView["fla_mcPlayerSlot1"],true);
         m_playerSlot1.setNationIconVisible(false);
         m_playerSlot2 = new LoadingPlayerSlot(m_mainView["fla_mcPlayerSlot2"],false);
         m_effBackGround = m_mainView["fla_mcEffBackGround"];
         m_effBackGround.gotoAndStop(1);
         onProgress(0);
      }
      
      override public function onProgress(param1:Number) : void
      {
         m_myProgress = param1 / 20;
         m_progress = m_myProgress + m_enemyProgress;
         if(!m_isComplete)
         {
            return;
         }
         m_bar.nowValue = m_progress;
         m_barText.text = m_progress + "/100";
         m_scene.text = MapControl.getInstance().m_currentMapData.name;
      }
      
      public function start() : void
      {
         var _loc1_:Vector.<LoadingSlotData> = LoadingDataModel.getInstance().getSlotList();
         if(_loc1_[0])
         {
            m_playerSlot1.update(_loc1_[0]);
         }
         if(_loc1_.length > 1 && _loc1_[1])
         {
            m_playerSlot2.update(_loc1_[1]);
         }
         m_effBackGround.gotoAndPlay(1);
         m_progress = 0;
         m_enemyProgress = 0;
         TimeManage.getInstance().add(1000,addEnemyProgress);
      }
      
      public function setEnemy(param1:int) : void
      {
         m_enemyProgress = param1 / 2;
         TimeManage.getInstance().remove(addEnemyProgress);
      }
      
      private function addEnemyProgress() : void
      {
         m_enemyProgress += 5;
         if(m_enemyProgress == 40)
         {
            TimeManage.getInstance().remove(addEnemyProgress);
         }
      }
   }
}

