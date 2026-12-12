package control.pass.normalPass
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.TimeManage;
   import control.map.MapControl;
   import control.pass.GphoneInInstanceView;
   import control.pass.PassControl;
   import control.room.RoomControl;
   import data.map.MapData;
   import data.passData.PassFollowData;
   import event.GameEvent;
   import render.sceneEffect.DoubleHitEffect;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class NormalPassView
   {
      
      public var m_followOpen:Boolean = false;
      
      private var m_panelFollowInstance:GphoneInInstanceView;
      
      private var m_followVisible:Boolean = true;
      
      protected var m_TDWaveData:TDWaveData;
      
      private var m_isWaitingMonster:Boolean = false;
      
      public function NormalPassView()
      {
         super();
         initTD();
         initListener();
      }
      
      private function initTD() : void
      {
         m_TDWaveData = new TDWaveData();
      }
      
      private function initListener() : void
      {
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         Global.g_LocalEvents.addEventListener("STORY_MONSTER_DIE",onMonsterDie);
         Global.g_LocalEvents.addEventListener("MAX_HIT_NUM_CHANGE",onMaxHitNumChange);
      }
      
      private function onMonsterDie(param1:GameEvent) : void
      {
         if(!m_followOpen)
         {
            return;
         }
         m_panelFollowInstance.onKill();
      }
      
      public function onSwitchMap(param1:GameEvent) : void
      {
         var _loc2_:MapData = null;
         this.updateMap();
         if(staticCFG.currentFightArea == 0)
         {
            this.closeFollow();
            this.setLeaveButtonVisible(true);
         }
         else
         {
            switch(int(staticCFG.currentFightArea) - 3)
            {
               case 0:
                  if(RoomControl.getInstance().isInRoom)
                  {
                     this.showOrHidFollowPanel(true);
                  }
                  else
                  {
                     this.showOrHidFollowPanel(false);
                  }
                  break;
               case 1:
               case 2:
               case 4:
               case 5:
               case 6:
               case 7:
                  this.showOrHidFollowPanel(true);
            }
         }
         this.m_TDWaveData.currentWaveIndex = 0;
         m_isWaitingMonster = false;
         if(staticCFG.currentFightArea != 0)
         {
            _loc2_ = MapControl.getInstance().mapData;
            if(_loc2_.isTDInstance)
            {
               this.m_TDWaveData.hasAnnounceWave = 0;
               this.setTDWaveTimer();
            }
            else
            {
               this.m_TDWaveData.hasAnnounceWave = 0;
               this.clearTDWaveTimer();
            }
         }
      }
      
      public function openFollow() : void
      {
         if(m_followOpen)
         {
            return;
         }
         if(!m_panelFollowInstance)
         {
            m_panelFollowInstance = new GphoneInInstanceView();
            m_panelFollowInstance.x = 760;
            m_panelFollowInstance.y = 0;
         }
         TimeManage.getInstance().add(1000,followTimer);
         var _loc1_:PassFollowData = PassControl.getInstance().follow;
         m_panelFollowInstance.initFollow(_loc1_);
         m_panelFollowInstance.visible = m_followVisible;
         m_followOpen = true;
         Global.g_SceneManager.addChildToScene(m_panelFollowInstance,7);
         m_panelFollowInstance.parent.setChildIndex(m_panelFollowInstance,0);
      }
      
      public function showOrHidFollowPanel(param1:Boolean) : void
      {
         m_followVisible = param1;
         if(m_panelFollowInstance)
         {
            m_panelFollowInstance.visible = m_followVisible;
         }
      }
      
      public function closeFollow() : void
      {
         if(!m_followOpen)
         {
            return;
         }
         TimeManage.getInstance().remove(followTimer);
         m_panelFollowInstance.clear();
         Global.g_SceneManager.removeChildFromScene(this.m_panelFollowInstance,7);
         m_followOpen = false;
      }
      
      private function followTimer() : void
      {
         this.m_panelFollowInstance.followTimer();
      }
      
      public function setLeaveButtonVisible(param1:Boolean) : void
      {
         if(m_panelFollowInstance)
         {
            m_panelFollowInstance.setLeaveButtonVisible(param1);
         }
      }
      
      public function updateMap() : void
      {
         var _loc1_:MapData = MapControl.getInstance().mapData;
         if(m_panelFollowInstance)
         {
            m_panelFollowInstance.updateName(_loc1_.name);
            this.m_panelFollowInstance.updateTDInfo();
         }
      }
      
      public function onMaxHitNumChange(param1:GameEvent) : void
      {
         if(m_panelFollowInstance)
         {
            m_panelFollowInstance.updateLianJi(String(DoubleHitEffect.getInstance().maxHitNum));
         }
      }
      
      public function setNextWave(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(!MapControl.getInstance().mapData.isTDInstance)
         {
            PromptControl.getInstance().debugText("在非TD场景中收到了TD信息");
            return;
         }
         this.setTDWaveTimer();
         this.m_TDWaveData.nextWaveTime = param1 + DateManage.getInstance().getTime().time / 1000;
         if(this.m_TDWaveData.currentWaveIndex != param2)
         {
            this.m_TDWaveData.currentWaveIndex = param2;
            m_isWaitingMonster = true;
         }
         this.m_TDWaveData.waveRestTime = param4 + DateManage.getInstance().getTime().time / 1000;
         this.onTDWaveTimer();
      }
      
      private function setTDWaveTimer() : void
      {
         TimeManage.getInstance().add(1000,onTDWaveTimer);
      }
      
      private function clearTDWaveTimer() : void
      {
         TimeManage.getInstance().remove(onTDWaveTimer);
      }
      
      private function onTDWaveTimer() : void
      {
         var _loc1_:int = 0;
         if(!MapControl.getInstance().mapData.isTDInstance)
         {
            this.clearTDWaveTimer();
            return;
         }
         if(m_panelFollowInstance)
         {
            this.m_panelFollowInstance.updateTDTime(this.m_TDWaveData.waveRestTime - DateManage.getInstance().getTime().time / 1000,this.m_TDWaveData.currentWaveIndex);
            _loc1_ = this.m_TDWaveData.nextWaveTime - DateManage.getInstance().getTime().time / 1000;
            if(_loc1_ <= 5 && this.m_TDWaveData.hasAnnounceWave < this.m_TDWaveData.currentWaveIndex)
            {
               if(this.m_TDWaveData.currentWaveIndex == MapControl.getInstance().mapData.TDMonsterWave)
               {
                  TDWaveShow.getShow().showLastWave();
               }
               else
               {
                  TDWaveShow.getShow().showFirstWave();
               }
               this.m_TDWaveData.hasAnnounceWave = this.m_TDWaveData.currentWaveIndex;
            }
            this.m_panelFollowInstance.updateTDName(this.m_TDWaveData.currentWaveIndex);
         }
      }
      
      public function get showBossPoint() : Boolean
      {
         if(this.m_TDWaveData.currentWaveIndex >= MapControl.getInstance().mapData.TDMonsterWave && !m_isWaitingMonster)
         {
            return true;
         }
         return false;
      }
      
      public function monsterEnter() : void
      {
         m_isWaitingMonster = false;
      }
   }
}

