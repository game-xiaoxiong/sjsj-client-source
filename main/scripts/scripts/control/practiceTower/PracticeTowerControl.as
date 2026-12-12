package control.practiceTower
{
   import cfg.Global;
   import cfg.constCFG;
   import control.HintTextControl;
   import control.conquer.ConquerControl;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import control.room.RoomControl;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.passData.PassData;
   import data.vip.VipEvent;
   import event.LocalEvent;
   import flash.events.Event;
   import func.kingdom.KingdomModule;
   import func.mission.MissionModule;
   import net.protocol.speedCompete.Send;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   import ui.mainUI.MainUIContorl;
   import ui.newTower.NewTowerControl;
   import ui.practiceTower.PracticeTowerPanel;
   import ui.uiLoad.UILoadControl;
   
   public class PracticeTowerControl implements IResetResourceWithProgress
   {
      
      private static var g_instance:PracticeTowerControl;
      
      public static const GP_EXTRA:int = 1;
      
      private var m_loadComplete:Boolean = false;
      
      private var m_practiceTowerPanel:PracticeTowerPanel;
      
      private var m_tobeOpen:Boolean;
      
      public function PracticeTowerControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("PracticeTowerControl是单例");
         }
         Global.g_LocalEvents.addEventListener("OPEN_PRACTICE_TOWER",onOpenPanel);
      }
      
      public static function getInstance() : PracticeTowerControl
      {
         if(!g_instance)
         {
            g_instance = new PracticeTowerControl();
         }
         return g_instance;
      }
      
      private function onOpenPanel(param1:LocalEvent) : void
      {
         this.openPanel();
      }
      
      public function startLoading() : void
      {
         Global.g_ResourcesManager.loadingSwf("PracticeTower",this);
         trace("开始试练塔资源");
         UILoadControl.getInstance().target = this;
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         trace("加载试练塔资源完毕：");
         UILoadControl.getInstance().onComplete(this);
         this.m_loadComplete = true;
         if(this.m_tobeOpen)
         {
            this.openPanel();
            this.m_tobeOpen = false;
         }
      }
      
      public function onProgress(param1:Number) : void
      {
         UILoadControl.getInstance().onProgress(param1,this);
      }
      
      public function get complete() : Boolean
      {
         return this.m_loadComplete;
      }
      
      public function openPanel() : void
      {
         if(!MissionModule.getInstance().getFunctionOpen(0))
         {
            MissionModule.getInstance().showFunctionHint(0);
            return;
         }
         if(this.m_loadComplete)
         {
            MissionModule.getInstance().openOrCloseTaskList(false);
            if(!m_practiceTowerPanel)
            {
               m_practiceTowerPanel = new PracticeTowerPanel();
            }
            m_practiceTowerPanel.show();
            this.m_practiceTowerPanel.reset();
            this.initListener();
         }
         else
         {
            this.startLoading();
            m_tobeOpen = true;
         }
         AutumnHarvestFruitSend.requestDrigtBottleData();
      }
      
      public function updateBottle(param1:Array) : void
      {
         if(m_practiceTowerPanel)
         {
            m_practiceTowerPanel.updateBottle(param1);
         }
      }
      
      public function closePanel() : void
      {
         if(!m_loadComplete)
         {
            return;
         }
         if(!m_practiceTowerPanel)
         {
            return;
         }
         onBack(null);
      }
      
      public function initListener() : void
      {
         this.m_practiceTowerPanel.addEventListener("BACK",onBack);
         Global.g_LocalEvents.addEventListener("StatusUpdate",onUpdateLeftTimes);
         Global.g_LocalEvents.addEventListener("MAX_SOUL_LEVEL_CHANGE",onUpdateButtonEnable);
      }
      
      private function removeListener() : void
      {
         if(this.m_practiceTowerPanel)
         {
            this.m_practiceTowerPanel.removeEventListener("BACK",onBack);
         }
         Global.g_LocalEvents.removeEventListener("StatusUpdate",onUpdateLeftTimes);
         Global.g_LocalEvents.removeEventListener("MAX_SOUL_LEVEL_CHANGE",onUpdateButtonEnable);
      }
      
      private function onUpdateLeftTimes(param1:VipEvent) : void
      {
         if(m_practiceTowerPanel && m_practiceTowerPanel.isPopUp)
         {
            m_practiceTowerPanel.resetLeftTimes();
         }
      }
      
      private function onUpdateButtonEnable(param1:LocalEvent) : void
      {
         if(m_practiceTowerPanel && m_practiceTowerPanel.isPopUp)
         {
            m_practiceTowerPanel.resetButtonEnable();
         }
      }
      
      public function onOpenConquer() : void
      {
         if(!MissionModule.getInstance().getFunctionOpen(6))
         {
            MissionModule.getInstance().showFunctionHint(6);
            return;
         }
         if(!checkLvEnable(900001))
         {
            return;
         }
         MainUIContorl.getInstance().openPanel();
         KingdomModule.getInstance().closePanel();
         ConquerControl.getInstance().openChoosePanel();
      }
      
      public function onOpenJianzhong() : void
      {
         if(!checkLvEnable(730002))
         {
            return;
         }
         RoomControl.getInstance().setRoomType(730002);
         RoomControl.getInstance().openHallPanel(13,true);
      }
      
      public function onOpenSpeed() : void
      {
         if(!checkLvEnable(700001))
         {
            return;
         }
         RoomControl.getInstance().setRoomType(constCFG.SPEED_COMPETE_ROOM_TYPE[0]);
         RoomControl.getInstance().openHallPanel(5,true);
         Send.requestSpeedCompeteList();
      }
      
      public function openPrepareFight() : void
      {
         if(!checkLvEnable(710001))
         {
            return;
         }
         RoomControl.getInstance().setRoomType(710001);
         RoomControl.getInstance().openHallPanel(7,true);
      }
      
      private function onBack(param1:Event) : void
      {
         if(this.m_practiceTowerPanel)
         {
            this.m_practiceTowerPanel.hide();
         }
         this.removeListener();
      }
      
      public function onOpenWolong() : void
      {
         if(!MissionModule.getInstance().getFunctionOpen(2))
         {
            MissionModule.getInstance().showFunctionHint(2);
            return;
         }
         if(!checkLvEnable(601011))
         {
            return;
         }
         NewTowerControl.getInstance().openNewTowerPanel();
      }
      
      public function getWoLongTime() : int
      {
         return int(GameData.g_comPassList.getPassComCount(601011));
      }
      
      public function checkLvEnable(param1:int) : Boolean
      {
         var _loc2_:PassData = GameData.g_passKeyBox.getValue(param1);
         if(GameData.me.level < _loc2_.lvS)
         {
            HintTextControl.getInstance().showMsgByIdArgWithProp(607,["",_loc2_.lvS]);
            return false;
         }
         return true;
      }
      
      private function canEnterPass(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:* = null;
         var _loc2_:int = int(GameData.g_comPassList.getPassComCount(param1));
         var _loc5_:PassData = GameData.g_passKeyBox.getValue(param1);
         if(param1 == 700001)
         {
            return 0;
         }
         _loc4_ = int(_loc5_.cycleCount);
         if(_loc2_ >= _loc4_)
         {
            return 1;
         }
         if(GameData.me.level < _loc5_.lvS)
         {
            return 2;
         }
         return 0;
      }
      
      public function get practiceTowerPanel() : PracticeTowerPanel
      {
         return m_practiceTowerPanel;
      }
      
      public function checkIsSpeedMap() : Boolean
      {
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         return _loc1_ >= 700001 && _loc1_ <= 700007;
      }
      
      public function checkCanEnterNotLeader() : Boolean
      {
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         if(_loc1_ >= 700001 && _loc1_ <= 700007)
         {
            return true;
         }
         if(_loc1_ >= 710001 && _loc1_ <= 710003)
         {
            return true;
         }
         if(_loc1_ == 730002 || _loc1_ == 280012 || _loc1_ == 280032)
         {
            return true;
         }
         return false;
      }
   }
}

