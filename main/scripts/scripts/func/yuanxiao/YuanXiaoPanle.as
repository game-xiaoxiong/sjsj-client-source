package func.yuanxiao
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import net.protocol.fishGame.FishGameSend;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class YuanXiaoPanle extends F_window implements ITween
   {
      
      private var m_player:YuanXiaoPlayer;
      
      private var m_socre:YuanXiaoPassSocre;
      
      private var m_startGame:YuanXiaoStartGame;
      
      private var m_endGame:YuanXiaoEndGame;
      
      private var m_toolPanel:YuanXiaoTool;
      
      private var m_arrDropItem:Vector.<YuanXiaoDrop> = new Vector.<YuanXiaoDrop>();
      
      private var m_iTime:int;
      
      private var m_iUpdateDropTime:int;
      
      private var m_labTime:F_label;
      
      private var m_labScore:F_label;
      
      private var m_labPassNum:F_label;
      
      private var m_vecTool:Vector.<F_absGrid> = new Vector.<F_absGrid>();
      
      public function YuanXiaoPanle(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["YuanXiaoUI"];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("YuanXiao_MainView_Mc") as MovieClip;
         m_player = new YuanXiaoPlayer(m_mainView["fla_mcPlayers"]);
         m_socre = new YuanXiaoPassSocre(m_mainView["fla_mcPassScore"]);
         m_startGame = new YuanXiaoStartGame(m_mainView["fla_mcStartGame"]);
         m_endGame = new YuanXiaoEndGame(m_mainView["fla_mcGetReward"]);
         m_toolPanel = new YuanXiaoTool(m_mainView["fla_mcTool"]);
         m_labTime = new F_label(m_mainView["fla_txtTime"]);
         m_labTime.text = "";
         m_labScore = new F_label(m_mainView["fla_txtScore"]);
         m_labScore.text = "0";
         m_labPassNum = new F_label(m_mainView["fla_txtPassId"]);
         m_labPassNum.text = "";
         m_labPassNum.visible = false;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_vecTool.push(new F_absGrid(_loc1_,m_mainView["fla_mcTool" + _loc1_]));
            _loc1_++;
         }
         super.createChildren();
         initGame();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         initGame();
      }
      
      override public function hide() : void
      {
         YuanXiaoControl.getInstance().resetStartState();
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         m_labTime.text = "";
         m_labScore.text = "0";
         YuanXiaoData.getInstance().onReStartGame();
         onPauseGame();
         m_endGame.onClosePanel(null);
      }
      
      public function initGame() : void
      {
         var _loc2_:Object = YuanXiaoData.getInstance().onGetPassInfoByPassId(1);
         m_labTime.text = _loc2_ ? int(_loc2_.Time) + "秒" : "0秒";
         m_labScore.text = _loc2_ ? "0/" + int(_loc2_.GoalScore) : "0";
         if(YuanXiaoData.getInstance().iLeaveTime)
         {
            m_startGame.onShowStartGame();
            m_endGame.onClosePanel(null);
         }
         else
         {
            YuanXiaoControl.getInstance().onClosePanel();
         }
         for each(var _loc1_:YuanXiaoDrop in m_arrDropItem)
         {
            _loc1_.removeItem();
         }
      }
      
      public function onStartNextGame() : void
      {
         onPauseGame();
         YuanXiaoData.getInstance().isResetToolState();
         m_iTime = 0;
         var _loc1_:int = YuanXiaoData.getInstance().iCurPass;
         var _loc2_:Object = YuanXiaoData.getInstance().onGetPassInfoByPassId(_loc1_ - 1);
         var _loc4_:int = YuanXiaoData.getInstance().onGetCurPassMaxScore();
         if(_loc4_ < YuanXiaoData.getInstance().iCurYuanXiaoNum)
         {
            PromptControl.getInstance().debugText("不够分数到下一层");
            YuanXiaoData.getInstance().onReStartGame();
            return;
         }
         var _loc3_:Object = YuanXiaoData.getInstance().onGetPassInfoByPassId(_loc1_);
         if(_loc3_ == null)
         {
            PromptControl.getInstance().debugText("恭喜你，通关了,这里要发送下协议");
            YuanXiaoData.getInstance().onReStartGame();
            return;
         }
         onShowTool();
      }
      
      private function onAddScore() : void
      {
         YuanXiaoData.getInstance().onAddYuanXiaoNum();
         YuanXiaoData.getInstance().iCurPass = YuanXiaoData.getInstance().iCurPass + 1;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_player != null)
         {
            m_player.onUpdatePlayer(param1);
         }
         onDropItemControll(param1);
         onUpdateTime(param1);
      }
      
      private function onPauseGame() : void
      {
         if(m_player != null)
         {
            m_player.onPlayeCanMove(false);
         }
         TweenControl.getInstance().removeTween(this);
         for each(var _loc1_:YuanXiaoDrop in m_arrDropItem)
         {
            _loc1_.removeItem();
         }
      }
      
      private function onShowTool() : void
      {
         if(m_toolPanel == null)
         {
            PromptControl.getInstance().debugText("道具面板有问题");
            return;
         }
         if(YuanXiaoData.getInstance().iCurPass == 1)
         {
            onShowScore();
         }
         else
         {
            m_toolPanel.onShowTool();
         }
      }
      
      public function onShowScore() : void
      {
         if(m_socre == null)
         {
            PromptControl.getInstance().debugText("分数目标面板有问题");
            return;
         }
         m_socre.onShow();
      }
      
      public function onRealStartGame() : void
      {
         if(m_player != null)
         {
            m_player.onPlayeCanMove(true);
         }
         YuanXiaoData.getInstance().onSetDropItemNum();
         TweenControl.getInstance().addTween(this);
      }
      
      private function onDropItemControll(param1:int) : void
      {
         var _loc3_:YuanXiaoDrop = null;
         var _loc4_:Boolean = YuanXiaoData.getInstance().isAddItem(param1);
         if(m_iUpdateDropTime <= 0)
         {
            _loc4_ = false;
         }
         for each(var _loc2_:YuanXiaoDrop in m_arrDropItem)
         {
            _loc2_.updateItemPosition(this.m_player,param1);
            if(_loc4_)
            {
               if(!_loc2_.isShow())
               {
                  _loc4_ = false;
                  _loc2_.addItem();
               }
            }
         }
         if(_loc4_)
         {
            _loc3_ = new YuanXiaoDrop();
            _loc3_.addItem();
            this.addChild(_loc3_);
            m_arrDropItem.push(_loc3_);
         }
      }
      
      private function onUpdateTime(param1:int) : void
      {
         m_iTime += param1;
         var _loc2_:int = YuanXiaoData.getInstance().getCurPassTime() * 1000 - m_iTime;
         m_iUpdateDropTime = _loc2_;
         if(_loc2_ < -5000)
         {
            onAddScore();
            onPauseGame();
            FishGameSend.requestFinishPass(YuanXiaoData.getInstance().iCurYuanXiaoNum);
            return;
         }
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         m_labTime.text = int(_loc2_ / 1000) + "秒";
         updateScore();
      }
      
      public function updateScore() : void
      {
         var _loc1_:Object = YuanXiaoData.getInstance().onGetPassInfoByPassId(YuanXiaoData.getInstance().iCurPass);
         if(_loc1_)
         {
            m_labScore.text = YuanXiaoData.getInstance().iCurYuanXiaoNum + "/" + int(_loc1_.GoalScore);
            if(YuanXiaoData.getInstance().iCurYuanXiaoNum >= int(_loc1_.GoalScore))
            {
               onAddScore();
               onPauseGame();
               m_iTime = YuanXiaoData.getInstance().getCurPassTime() * 1000;
               m_labTime.text = "0秒";
               FishGameSend.requestFinishPass(YuanXiaoData.getInstance().iCurYuanXiaoNum);
               return;
            }
         }
         else
         {
            m_labScore.text = YuanXiaoData.getInstance().iCurYuanXiaoNum + "";
         }
         m_labPassNum.text = "第" + YuanXiaoData.getInstance().iCurPass + "关";
         updateToolIcon();
      }
      
      public function onEndGame() : void
      {
         if(m_endGame == null)
         {
            return;
         }
         m_endGame.onShow();
      }
      
      private function updateToolIcon() : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:int = 0;
         if(m_vecTool == null)
         {
            return;
         }
         var _loc1_:Array = [];
         if(YuanXiaoData.getInstance().bIsAddTime)
         {
            _loc1_.push(30094);
         }
         if(YuanXiaoData.getInstance().bIsAddMovie)
         {
            _loc1_.push(30095);
         }
         if(YuanXiaoData.getInstance().iLarge)
         {
            _loc1_.push(30096);
         }
         _loc2_ = 0;
         while(_loc2_ < m_vecTool.length)
         {
            m_vecTool[_loc2_].removeIcon();
            if(_loc2_ < _loc1_.length)
            {
               _loc3_ = GameData.g_propList.getProp(_loc1_[_loc2_]);
               m_vecTool[_loc2_].addOrUpdateIcon(_loc3_);
            }
            _loc2_++;
         }
      }
      
      public function addTime() : void
      {
         m_iTime += 10;
      }
   }
}

