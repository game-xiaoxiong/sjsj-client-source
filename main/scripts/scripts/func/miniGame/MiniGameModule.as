package func.miniGame
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import control.prompt.PromptWindowControl;
   import data.ButtonLogCfg;
   import data.GameData;
   import data.MiniGameData;
   import data.ServerList;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import func.miniGame.rank.MiniGameRank;
   import func.miniGame.rank.MiniGameRankData;
   import func.mission.MissionModule;
   import net.protocol.miniGame.Send;
   import render.role.PlayerFashion;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.uiLoad.UILoadControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   import wx.core.UIComponent;
   
   public class MiniGameModule extends EventDispatcher implements IResetResourceWithProgress
   {
      
      private static var g_instance:MiniGameModule;
      
      private var m_gameStage:UIComponent;
      
      private var m_game:Sprite;
      
      private var m_isLoading:Boolean;
      
      private var m_tobeOpen:Boolean;
      
      private var m_fashion:PlayerFashion;
      
      private var m_miniGameScore:int;
      
      private var m_miniGameCombo:int;
      
      private var m_miniGameTodayScore:int;
      
      private var m_currentGameScore:int;
      
      private var m_exchangeDic:Dictionary;
      
      private var m_itemIdArr:Array;
      
      private var m_limitArr:Array;
      
      private var m_exchangeTimesArr:Array;
      
      private var m_rankArr:Vector.<MiniGameRankData>;
      
      public var myRank:MiniGameRankData;
      
      private var m_rankList:MiniGameRank;
      
      private var m_sprite:Sprite;
      
      private var m_backGround:MovieClip;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_btnRank:SimpleButton;
      
      private var m_btnDescribe:SimpleButton;
      
      public function MiniGameModule()
      {
         super();
         if(g_instance)
         {
            throw new Error("MiniGameModule是单例");
         }
         m_itemIdArr = [];
         m_exchangeTimesArr = [];
         m_exchangeDic = new Dictionary();
         m_rankArr = new Vector.<MiniGameRankData>();
         MiniGameData.getInstance();
      }
      
      public static function getInstance() : MiniGameModule
      {
         if(g_instance == null)
         {
            g_instance = new MiniGameModule();
         }
         return g_instance;
      }
      
      public function sortRank() : void
      {
         var _loc1_:int = 0;
         m_rankArr.sort(compare);
         var _loc2_:int = int(m_rankArr.length);
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            m_rankArr[_loc1_].rank = _loc1_ + 1;
            _loc1_++;
         }
      }
      
      private function compare(param1:MiniGameRankData, param2:MiniGameRankData) : int
      {
         if(param1.score != param2.score)
         {
            return param2.score - param1.score;
         }
         return param2.combo - param1.combo;
      }
      
      public function putValue(param1:MiniGameRankData) : void
      {
         m_rankArr[param1.rank - 1] = param1;
      }
      
      public function getValue(param1:int) : MiniGameRankData
      {
         if(param1 > 0 && param1 <= m_rankArr.length)
         {
            return m_rankArr[param1 - 1];
         }
         return null;
      }
      
      public function getLength() : int
      {
         return m_rankArr.length;
      }
      
      public function updateMyScore(param1:int, param2:int) : void
      {
         var _loc3_:MiniGameRankData = null;
         var _loc4_:int = 0;
         if(myRank)
         {
            _loc4_ = myRank.score;
            if(_loc4_ < param1 || _loc4_ == param1 && myRank.combo < param2)
            {
               myRank.score = param1;
               myRank.combo = param2;
               sortRank();
            }
         }
         else if(m_rankArr.length < 100)
         {
            _loc3_ = new MiniGameRankData();
            _loc3_.rank = m_rankArr.length;
            _loc3_.id = GameData.g_id;
            _loc3_.name = GameData.me.name;
            _loc3_.score = param1;
            _loc3_.combo = param2;
            myRank = _loc3_;
            m_rankArr.push(_loc3_);
            sortRank();
         }
         else
         {
            _loc4_ = m_rankArr[99].score;
            if(_loc4_ < param1 || _loc4_ == param1 && m_rankArr[99].combo < param2)
            {
               _loc3_ = new MiniGameRankData();
               _loc3_.rank = 100;
               _loc3_.id = GameData.g_id;
               _loc3_.name = GameData.me.name;
               _loc3_.score = param1;
               _loc3_.combo = param2;
               myRank = _loc3_;
               m_rankArr[99] = _loc3_;
               sortRank();
            }
         }
      }
      
      public function openRankList() : void
      {
         if(m_rankList == null)
         {
            m_rankList = new MiniGameRank();
         }
         if(!m_rankList.isPopUp)
         {
            m_rankList.show();
         }
      }
      
      public function refreshRankList() : void
      {
         if(m_rankList && m_rankList.isPopUp)
         {
            this.sortRank();
            m_rankList.refreshList();
         }
      }
      
      public function openGame() : void
      {
         var _loc1_:Sprite = null;
         if(m_gameStage && m_game)
         {
            m_gameStage.show();
            if(m_game["mGame"])
            {
               this.m_game["startGam"]();
            }
            m_tobeOpen = false;
         }
         else if(!m_isLoading)
         {
            m_tobeOpen = true;
            if(!m_game)
            {
               _loc1_ = Global.g_ResourcesManager.getResForDisObj("miniGame") as Sprite;
               if(_loc1_)
               {
                  this.resetGame(_loc1_);
               }
               else
               {
                  UILoadControl.getInstance().target = this;
                  Global.g_ResourcesManager.loadingMiniGame("Bej3Preloader",this);
                  MiniGameControl.getInstance().loadSwfWithModule();
                  m_isLoading = true;
               }
            }
         }
      }
      
      public function onProgress(param1:Number) : void
      {
         MiniGameControl.getInstance().onProgressWithModule(param1);
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         MiniGameControl.getInstance().onloadingCompletedWithModule();
      }
      
      public function allLoadingCompleted() : void
      {
         m_isLoading = false;
         this.initBackGround();
         this.openGame();
      }
      
      private function initBackGround() : void
      {
         m_backGround = Global.g_ResourcesManager.getResForDisObj("SJ_MiniGame_BackGround") as MovieClip;
         m_backGround.mouseEnabled = false;
         m_backGround.mouseChildren = false;
         m_backGround.x = -160;
         m_backGround.y = -5;
         m_btnExchange = Global.g_ResourcesManager.getResForDisObj("SJ_MiniGameBtn_Exchange") as SimpleButton;
         m_btnExchange.x = -90;
         m_btnExchange.y = 150;
         m_btnExchange.addEventListener("click",onShowExchange);
         m_btnRank = Global.g_ResourcesManager.getResForDisObj("SJ_MiniGameBtn_Rank") as SimpleButton;
         m_btnRank.x = -90;
         m_btnRank.y = 220;
         m_btnRank.addEventListener("click",onShowRank);
         m_btnDescribe = Global.g_ResourcesManager.getResForDisObj("SJ_MiniGameBtn_Describe") as SimpleButton;
         m_btnDescribe.x = -90;
         m_btnDescribe.y = 290;
         m_btnDescribe.addEventListener("click",onShowDescribe);
         if(!m_gameStage)
         {
            m_gameStage = new UIComponent();
            m_gameStage.x += 160;
            m_gameStage.y += 5;
         }
         m_gameStage.addChildAt(m_backGround,0);
         m_gameStage.addChild(m_btnExchange);
         m_gameStage.addChild(m_btnRank);
         m_gameStage.addChild(m_btnDescribe);
      }
      
      private function onShowExchange(param1:MouseEvent) : void
      {
         Send.requestMiniGameScore(0);
         Send.requestExchangeInfo();
         MiniGameControl.getInstance().openExchangePanel();
      }
      
      private function onShowRank(param1:MouseEvent) : void
      {
         openRankList();
      }
      
      private function onShowDescribe(param1:MouseEvent) : void
      {
         MiniGameControl.getInstance().openKafuPanel();
      }
      
      private function resetGame(param1:Sprite) : void
      {
         var _loc2_:Event = null;
         if(!m_game)
         {
            m_game = param1;
            m_game.addEventListener("SendFinalScoreEvent",onSendFinalScore);
            m_game.addEventListener("TUICHUYOUXI_COMFIRM",onTuichuyouxiComfirm);
            m_game.addEventListener("JIFENDUIHUAN_COMFIRM",onJifenduihuanComfirm);
            m_game.addEventListener("someoneHasCheated",onCheat);
            m_gameStage.addChild(m_game);
         }
         if(m_tobeOpen)
         {
            this.openGame();
            _loc2_ = new Event("GAMESTART");
            m_game.dispatchEvent(_loc2_);
         }
         this.addFashion();
      }
      
      public function addFashion() : void
      {
         if(!this.m_fashion)
         {
            this.m_fashion = new PlayerFashion();
            m_fashion.setNationIconPosition(-60,-30);
         }
         m_fashion.reset(GameData.me);
         this.m_game["setPlayerImg"](this.m_fashion);
      }
      
      public function changeMaxStep(param1:int) : void
      {
         if(m_game)
         {
            m_game["setMaxMoveStep"](param1);
         }
      }
      
      private function onSendFinalScore(param1:Event) : void
      {
         var _loc2_:Array = param1["eventInfo"] as Array;
         this.m_currentGameScore = _loc2_[0];
         this.m_miniGameCombo = _loc2_[1];
         MiniGameData.getInstance().finalScore = _loc2_[0];
         Send.requestMiniGameScore(_loc2_[0],_loc2_[1]);
         Send.requestExchangeInfo();
      }
      
      private function onTuichuyouxiComfirm(param1:Event) : void
      {
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack("确定要退出游戏吗？","提示",2);
         _loc2_.yesLabel = "退出游戏";
         _loc2_.noLabel = "返回游戏";
         PromptWindowControl.getInstance().prompt(_loc2_);
         _loc2_.yesCallBack = onTuichuYes;
         _loc2_.noCallBack = onTuichuNo;
      }
      
      private function onJifenduihuanComfirm(param1:Event) : void
      {
         var _loc2_:String = "本次游戏积分:" + this.m_currentGameScore / 10 + "\n" + "今日已获得积分:" + this.miniGameTodayScore + "/5000";
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "score":this.m_currentGameScore / 10,
            "doubleHit":this.m_miniGameCombo,
            "todayScore":this.miniGameTodayScore.toString()
         });
         ReportLogUtils.send(_loc3_,"orbmentGame");
         var _loc4_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"游戏结算",2);
         _loc4_.yesLabel = "再玩一次";
         _loc4_.noLabel = "退出游戏";
         PromptWindowControl.getInstance().prompt(_loc4_);
         _loc4_.yesCallBack = onJifenYes;
         _loc4_.noCallBack = onJifenNo;
      }
      
      private function onCheat(param1:Event) : void
      {
         PromptControl.getInstance().debugText("改你妹的内存啊！！！");
      }
      
      private function onTuichuYes() : void
      {
         onExitJewerlyGame();
      }
      
      private function onTuichuNo() : void
      {
         var _loc1_:Event = new Event("returnGameEvent");
         m_game.dispatchEvent(_loc1_);
      }
      
      private function onJifenYes() : void
      {
         onPlayAgain();
      }
      
      private function onJifenNo() : void
      {
         onExitJewerlyGame();
      }
      
      private function onExitJewerlyGame() : void
      {
         this.removeGame();
         m_gameStage.hide();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_PANEL_CLOSE",[ButtonLogCfg.MiniGame]));
         MissionModule.getInstance().taskListVisible = true;
      }
      
      private function onPlayAgain() : void
      {
         Send.requestMiniGameScore(0);
         Send.requestExchangeInfo();
         this.removeGame();
         this.openGame();
      }
      
      private function removeGame() : void
      {
         if(this.m_game)
         {
            m_game["stop"]();
            this.m_gameStage.removeChild(this.m_game);
            m_game.removeEventListener("SendFinalScoreEvent",onSendFinalScore);
            m_game.removeEventListener("TUICHUYOUXI_COMFIRM",onTuichuyouxiComfirm);
            m_game.removeEventListener("JIFENDUIHUAN_COMFIRM",onJifenduihuanComfirm);
            m_game.removeEventListener("someoneHasCheated",onCheat);
            m_game = null;
         }
      }
      
      public function get miniGameTodayScore() : int
      {
         return m_miniGameTodayScore;
      }
      
      public function set miniGameTodayScore(param1:int) : void
      {
         m_miniGameTodayScore = param1;
      }
      
      public function get exchangeDic() : Dictionary
      {
         return m_exchangeDic;
      }
      
      public function set exchangeDic(param1:Dictionary) : void
      {
         m_exchangeDic = param1;
      }
      
      public function get exchangeTimesArr() : Array
      {
         return m_exchangeTimesArr;
      }
      
      public function set exchangeTimesArr(param1:Array) : void
      {
         m_exchangeTimesArr = param1;
      }
      
      public function get limitArr() : Array
      {
         return m_limitArr;
      }
      
      public function set limitArr(param1:Array) : void
      {
         m_limitArr = param1;
      }
      
      public function get itemIdArr() : Array
      {
         return m_itemIdArr;
      }
      
      public function set itemIdArr(param1:Array) : void
      {
         m_itemIdArr = param1;
      }
      
      public function get miniGameScore() : int
      {
         return m_miniGameScore;
      }
      
      public function set miniGameScore(param1:int) : void
      {
         m_miniGameScore = param1;
      }
   }
}

