package ui.pata
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import control.map.MapControl;
   import control.player.RoleMonsterControl;
   import data.GameData;
   import data.pata.PA_TA_STATE;
   import data.pata.PaTaData;
   import data.propData.ChatGoods;
   import event.GameEvent;
   import event.LocalEvent;
   import event.MainButtonEvent;
   import flash.events.Event;
   import func.orbment.OrbmentGainControl;
   import net.protocol.chat.Send;
   import net.protocol.pata.Send;
   import ui.PopUpControl;
   import ui.map.BossPointArrow;
   import ui.story.StoryPanel;
   import ui.uiLoad.UILoadControl;
   
   public class PaTaControl implements IResetResourceWithProgress
   {
      
      private static var m_instance:PaTaControl;
      
      public static const TOTAL_LAYER:int = 40;
      
      public static const MAP_ID_BASE:int = 60100;
      
      private var m_mainView:PaTaMainView;
      
      private var m_rewardView:PaTaRewardView;
      
      private var m_heroBoard:HeroBoardView;
      
      private var m_timeBoard:PaTaTimeView;
      
      private var m_paper:DragonTowerPaper;
      
      private var m_isLoaded:Boolean = false;
      
      private var m_isNeedOpenMain:Boolean = false;
      
      private var m_isNeedOpenReward:Boolean = false;
      
      private var m_isNeedOpenHero:Boolean = false;
      
      private var m_isNeedOpenTime:Boolean = false;
      
      private var m_zhugeliangPanel:StoryPanel;
      
      public function PaTaControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : PaTaControl
      {
         if(!m_instance)
         {
            m_instance = new PaTaControl();
         }
         return m_instance;
      }
      
      public function init() : void
      {
      }
      
      private function exitToWorld(param1:GameEvent) : void
      {
         var _loc2_:int = int(GameData.g_fromSceneToHere);
         if(_loc2_ > 60100 && _loc2_ <= 60100 + 40 && PaTaData.passAll == false)
         {
            showRewardView();
         }
         if(_loc2_ > 60100 && _loc2_ <= 60100 + 40)
         {
            GameData.g_comPassList.onPassPass(601011);
         }
         closeTimeBoard();
      }
      
      private function onMonsterDie(param1:Event) : void
      {
         if(RoleMonsterControl.getInstance().allMonsterBeKilled() == false)
         {
            return;
         }
         PaTaData.finishFloor = PaTaData.curFloor;
         var _loc2_:int = MapControl.getInstance().mapData.id;
         sendFloorInfo(_loc2_ - 60100);
         if(_loc2_ == 60100 + 40)
         {
            BossPointArrow.getBossPointArrow().destroy();
            PaTaData.finishFloor = 40;
         }
      }
      
      private function sendFloorInfo(param1:int) : void
      {
         var _loc2_:String = null;
         if(param1 == 30)
         {
            _loc2_ = "三十";
         }
         else
         {
            if(param1 != 40)
            {
               return;
            }
            _loc2_ = "四十";
         }
         var _loc3_:ChatGoods = new ChatGoods();
         _loc3_.putPlayer(1,GameData.me);
         _loc3_.putStr(2,_loc2_);
         net.protocol.chat.Send.sendTextMsgItems(9,624,_loc3_);
      }
      
      private function onOpenOrClosePaper(param1:MainButtonEvent) : void
      {
         if(m_paper == null)
         {
            m_paper = new DragonTowerPaper();
         }
         if(m_paper.isPopUp)
         {
            PopUpControl.removePopUp(m_paper);
         }
         else
         {
            PopUpControl.addPopUp(m_paper);
            PopUpControl.centerPopUp(m_paper);
         }
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         m_isLoaded = true;
         UILoadControl.getInstance().onComplete(this);
         if(m_isNeedOpenMain)
         {
            showMainView();
         }
         if(m_isNeedOpenReward)
         {
            showRewardView();
         }
         if(m_isNeedOpenHero)
         {
            showHeroBoard();
         }
      }
      
      public function onProgress(param1:Number) : void
      {
         UILoadControl.getInstance().onProgress(param1,this);
      }
      
      public function showMainView() : void
      {
         var _loc1_:PA_TA_STATE = null;
         net.protocol.pata.Send.getBoard();
         if(m_isLoaded)
         {
            if(PaTaData.dataList.length == 0)
            {
               _loc1_ = new PA_TA_STATE();
               _loc1_.passId = 601011;
               _loc1_.maxLevel = 0;
               _loc1_.maxLevelTime = 0;
               _loc1_.powerfulLevel = 0;
               _loc1_.powerfulLevelTime = 0;
               PaTaData.dataList.push(_loc1_);
            }
            if(m_mainView == null)
            {
               m_mainView = new PaTaMainView();
            }
            m_mainView.refreshData();
            m_mainView.show();
            m_isNeedOpenMain = false;
         }
         else
         {
            loadSwf();
            m_isNeedOpenMain = true;
         }
      }
      
      private function loadSwf() : void
      {
         Global.g_ResourcesManager.loadingSwf("pata",this);
         UILoadControl.getInstance().target = this;
      }
      
      public function showRewardView() : void
      {
         net.protocol.pata.Send.getBoard();
         if(m_isLoaded)
         {
            if(m_rewardView == null)
            {
               m_rewardView = new PaTaRewardView();
            }
            closeTimeBoard();
            m_rewardView.setFromTo(1,PaTaData.finishFloor);
            m_rewardView.setReward();
            m_rewardView.resetCurFloor();
            m_rewardView.show();
            m_isNeedOpenReward = false;
            OrbmentGainControl.getInstance().PopToTop();
         }
         else
         {
            loadSwf();
            m_isNeedOpenReward = true;
         }
      }
      
      public function resetCurFloor() : void
      {
         if(m_rewardView)
         {
            m_rewardView.resetCurFloor();
         }
      }
      
      public function showHeroBoard() : void
      {
         if(m_isLoaded)
         {
            if(m_heroBoard == null)
            {
               m_heroBoard = new HeroBoardView();
            }
            m_heroBoard.show();
            m_heroBoard.updateData();
            m_isNeedOpenHero = false;
         }
         else
         {
            loadSwf();
            m_isNeedOpenHero = true;
         }
      }
      
      public function resetHeroData() : void
      {
         if(m_mainView)
         {
            m_mainView.updatePower();
         }
      }
      
      public function showTimeBoard() : void
      {
         if(m_isLoaded)
         {
            if(m_timeBoard == null)
            {
               m_timeBoard = new PaTaTimeView();
            }
            m_timeBoard.show();
            m_isNeedOpenTime = false;
         }
         else
         {
            m_isNeedOpenTime = true;
         }
      }
      
      public function closeTimeBoard() : void
      {
         if(m_isLoaded)
         {
            if(m_timeBoard)
            {
               m_timeBoard.hide();
            }
            m_isNeedOpenTime = false;
         }
         else
         {
            m_isNeedOpenTime = false;
         }
      }
      
      public function onSwitchMapEnd(param1:LocalEvent) : void
      {
         var _loc2_:int = MapControl.getInstance().mapData.id;
         if(_loc2_ > 60100 && _loc2_ <= 60100 + 40)
         {
            if(_loc2_ != 60100 + PaTaData.startFloor)
            {
               PaTaData.curFloor = _loc2_ - 60100;
            }
            showTimeBoard();
         }
         else
         {
            closeTimeBoard();
         }
      }
      
      public function showZhugeLiangPanel() : void
      {
         closeZhugeLiangPanel();
         var _loc2_:int = int(GameData.me.mapID);
         var _loc3_:String = "做得不错，不过也就到此为止了！回去好好锻炼再来挑战吧！";
         var _loc4_:String = "再来挑战";
         if(RoleMonsterControl.getInstance().allMonsterBeKilled())
         {
            _loc3_ = "没有时间了，快去下一层吧，不然就要接受我的惩罚了。";
            _loc4_ = "快去下一层";
         }
         else if(_loc2_ >= 60101 && _loc2_ <= 60110)
         {
            _loc3_ = "现在你的实力还远远不够，回去提升武魂等级和强化装备之后再来挑战吧！";
            _loc4_ = "提升武魂等级,强化装备";
         }
         else if(_loc2_ <= 60100 + 40 - 20)
         {
            _loc3_ = "做得不错，不过也就到此为止了！回去好好锻炼武魂再来挑战吧！";
            _loc4_ = "锻炼武魂";
         }
         else if(_loc2_ <= 60100 + 40 - 10)
         {
            _loc3_ = "你很厉害，但是还不够，回去提升武魂的实力再来挑战吧！";
            _loc4_ = "武魂的实力";
         }
         else if(_loc2_ <= 60100 + 40 - 5)
         {
            _loc3_ = "竟然能够到达这里，你是强者，可惜也只能到此为止。回去提升武魂的实力再来挑战吧！";
            _loc4_ = "强者,武魂的实力";
         }
         else if(_loc2_ <= 60100 + 40)
         {
            _loc3_ = "成为王者的道路不会那么顺利，你只能选择变得更强。回去提升武魂的实力再来挑战吧！";
            _loc4_ = "王者,武魂的实力;";
         }
         var _loc1_:XML = new XML("<item panelId=\'0\' panelX=\'250\' panelY=\'70\' infoId=\'49\' text=\'" + _loc3_ + "\' keys=\'" + _loc4_ + "\' keyColor=\'0xffff00\' lastTime=\'5000\'/>");
         m_zhugeliangPanel = new StoryPanel(_loc1_);
         m_zhugeliangPanel.addEventListener("STORY_TEXT_END",onzhugeliangPanelEnd);
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onzhugeliangPanelEnd);
      }
      
      private function onzhugeliangPanelEnd(param1:GameEvent) : void
      {
         this.closeZhugeLiangPanel();
      }
      
      public function closeZhugeLiangPanel() : void
      {
         if(m_zhugeliangPanel)
         {
            m_zhugeliangPanel.removeEventListener("STORY_TEXT_END",onzhugeliangPanelEnd);
            Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onzhugeliangPanelEnd);
            m_zhugeliangPanel.closePanel();
            m_zhugeliangPanel = null;
         }
      }
   }
}

