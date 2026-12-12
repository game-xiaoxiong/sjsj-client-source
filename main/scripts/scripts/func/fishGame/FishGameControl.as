package func.fishGame
{
   import cfg.Global;
   import control.RenderControl;
   import control.TimeManage;
   import control.data.DataActionControl;
   import data.GameData;
   import data.PlayerData;
   import func.fishGame.data.FishConfigData;
   import func.fishGame.data.FishConfigDataItem;
   import func.fishGame.data.FishGameData;
   import func.fishGame.data.FishStatus;
   import func.fishGame.data.PassConfigData;
   import func.fishGame.data.PassConfigDataItem;
   import func.fishGame.ui.FishGamePanel;
   import func.fishGame.ui.FishItem;
   import func.fishGame.ui.GameDialogMenghuo;
   import func.fishGame.ui.GameDialogPassTip;
   import func.fishGame.ui.GameDialogStart;
   import func.fishGame.ui.GameDialogTools;
   import net.protocol.fishGame.FishGameSend;
   import ui.prompt.PromptControl;
   
   public class FishGameControl
   {
      
      private static var g_instance:FishGameControl;
      
      private static const IS_ACTIVITY_OPEN:Boolean = true;
      
      private var m_funcData:FishGameData;
      
      private var m_fishGamePanel:FishGamePanel;
      
      private var m_startDialog:GameDialogStart;
      
      private var m_tipDialog:GameDialogPassTip;
      
      private var m_toolDialog:GameDialogTools;
      
      private var m_overDialog:GameDialogMenghuo;
      
      public var initFish:Boolean = true;
      
      private var m_fishVec:Vector.<FishItem> = new Vector.<FishItem>();
      
      private var m_randomArr:Array;
      
      private var m_buffArr:Array = [];
      
      private var m_fishArr:Array;
      
      private var m_isWithoutServer:Boolean;
      
      public function FishGameControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("单例");
         }
         absInitData();
         absInitProtocal();
         absInitPanel();
      }
      
      public static function getInstance() : FishGameControl
      {
         if(!g_instance)
         {
            g_instance = new FishGameControl();
         }
         return g_instance;
      }
      
      public function get funcData() : FishGameData
      {
         return m_funcData;
      }
      
      private function absInitPanel() : void
      {
         m_fishGamePanel = new FishGamePanel();
         m_startDialog = new GameDialogStart();
         m_overDialog = new GameDialogMenghuo();
         m_toolDialog = new GameDialogTools();
         m_tipDialog = new GameDialogPassTip();
      }
      
      public function openGameDialog(param1:String, param2:int = 1) : void
      {
         switch(param1)
         {
            case "start":
               m_startDialog.show();
               m_startDialog.updateCount();
               break;
            case "tip":
               m_tipDialog.show();
               break;
            case "tool":
               m_toolDialog.show();
               break;
            case "over":
               m_overDialog.rewardPass = param2;
               m_overDialog.show();
         }
      }
      
      private function absInitData() : void
      {
         m_funcData = new FishGameData();
         m_fishArr = [];
      }
      
      private function absInitProtocal() : void
      {
      }
      
      public function openFishGamePanel() : void
      {
         m_fishGamePanel.show();
      }
      
      public function getMainView() : FishGamePanel
      {
         return m_fishGamePanel;
      }
      
      public function checkIsCatchFish(param1:Number, param2:Number) : Boolean
      {
         var _loc3_:FishItem = getCatchedFish(param1,param2);
         if(_loc3_)
         {
            m_funcData.justCatchedFish = _loc3_;
            _loc3_.renderType = 2;
            return true;
         }
         return false;
      }
      
      private function checkInRect(param1:Number, param2:Number, param3:FishItem) : Boolean
      {
         var _loc5_:Number = param3.data.x - param3.width / 2;
         var _loc4_:Number = param3.data.y + param3.actionYoffset - param3.height;
         if(param2 > _loc4_ && param2 < _loc4_ + param3.height)
         {
            if(param1 > _loc5_ && param1 < _loc5_ + param3.width)
            {
               return true;
            }
         }
         return false;
      }
      
      private function getCatchedFish(param1:Number, param2:Number) : FishItem
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < m_fishVec.length)
         {
            if(checkInRect(param1,param2,m_fishVec[_loc3_]))
            {
               return m_fishVec[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function addFish(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc6_:FishItem = this.getFish();
         if(m_fishVec.indexOf(_loc6_) != -1)
         {
            trace("死鱼复活！！！！！！");
         }
         if(_loc6_ == m_funcData.justCatchedFish)
         {
         }
         var _loc7_:FishConfigDataItem = FishConfigData.getInstance().getItem(param1);
         var _loc5_:PlayerData = new PlayerData();
         _loc5_.actID = 3;
         _loc5_.soulID = _loc7_.soulId;
         _loc5_.classID = _loc7_.soulId;
         if(_loc5_.classID == 2019)
         {
            param3 = getRandom(433,560);
         }
         if(_loc5_.classID == 2020)
         {
            if(param4 == 1)
            {
               param2 = -20;
            }
            else
            {
               param2 = 1020;
            }
            param3 = getRandom(380,550);
         }
         _loc5_.x = param2;
         _loc5_.y = param3;
         _loc5_.dir = param4;
         _loc5_.id = param1;
         _loc5_.suitBodyId = 0;
         _loc5_.panelDir = param4;
         _loc5_.modelId = 2;
         _loc5_.h = 0;
         _loc6_.confIndex = param1;
         _loc6_.renderType = 1;
         _loc6_.ox = param2;
         _loc6_.oy = param3;
         _loc6_.reset(_loc5_);
         _loc6_.showOrHide(true,m_fishGamePanel.getFishLayer());
         m_fishVec.push(_loc6_);
      }
      
      public function killFish(param1:FishItem) : void
      {
         if(m_fishVec.indexOf(param1) != -1)
         {
            param1.showOrHide(false,m_fishGamePanel.getFishLayer());
            param1.data.x = 0;
            param1.data.y = 0;
            this.recycleFish(param1);
            m_fishVec.splice(m_fishVec.indexOf(param1),1);
         }
      }
      
      private function startToAddRandomFish(param1:Boolean = true) : void
      {
         var _loc2_:PassConfigDataItem = null;
         if(param1 != false)
         {
            _loc2_ = PassConfigData.getInstance().getItem(m_funcData.currentPass);
            m_randomArr = _loc2_.randomArr.concat();
         }
         TimeManage.getInstance().add(1500,addRandomFish);
      }
      
      public function addBuff(param1:int) : void
      {
         m_buffArr.push(param1);
      }
      
      public function checkInBuff(param1:int) : Boolean
      {
         if(m_buffArr.indexOf(param1) != -1)
         {
            return true;
         }
         return false;
      }
      
      private function addRandomFish() : void
      {
         if(m_funcData.gameStatus == 3)
         {
            return;
         }
         if(m_randomArr.length <= 0)
         {
            return;
         }
         var _loc5_:int = getRandom(0,m_randomArr.length - 1);
         var _loc1_:int = int(m_randomArr[_loc5_]);
         m_randomArr.splice(_loc5_,1);
         var _loc4_:int = getRandom(233,560);
         var _loc2_:int = getRandom(0,1) == 0 ? 1 : -1;
         var _loc3_:int = getRandom(200,1000);
         addFish(_loc1_,_loc3_,_loc4_,_loc2_);
      }
      
      public function getRandom(param1:Number, param2:Number) : int
      {
         return Math.floor(Math.random() * (param2 - param1 + 1)) + param1;
      }
      
      public function startGame(param1:int) : void
      {
         if(m_isWithoutServer)
         {
            param1++;
         }
         if(param1 == 0)
         {
            param1 = 1;
         }
         var _loc2_:int = m_funcData.currentPass;
         m_funcData.currentPass = param1;
         m_funcData.gameStatus = 1;
         if(this.initFish)
         {
            startRenderAllFish();
            TimeManage.getInstance().add(1000,startTickCount);
            addInitFishes(param1);
            startToAddRandomFish();
         }
      }
      
      public function continueGame() : void
      {
         m_funcData.gameStatus = 1;
         startRenderAllFish();
         TimeManage.getInstance().add(1000,startTickCount);
         startToAddRandomFish(false);
      }
      
      private function addInitFishes(param1:int) : void
      {
         var _loc3_:int = 0;
         if(param1 == 0)
         {
            param1 = 1;
         }
         var _loc4_:PassConfigDataItem = PassConfigData.getInstance().getItem(param1);
         var _loc2_:Vector.<FishStatus> = _loc4_.fishStatusVec;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            addFish(_loc2_[_loc3_].fishId,_loc2_[_loc3_].x,_loc2_[_loc3_].y,_loc2_[_loc3_].dir);
            _loc3_++;
         }
      }
      
      private function startRenderAllFish() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_fishVec.length)
         {
            RenderControl.getInstance().addItem(m_fishVec[_loc1_]);
            _loc1_++;
         }
         trace("++++++++++++++++++++++++++++fish count = " + m_fishVec.length);
      }
      
      private function stopRenderAllFish() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_fishVec.length)
         {
            RenderControl.getInstance().removeItem(m_fishVec[_loc1_]);
            _loc1_++;
         }
      }
      
      public function pauseGame() : void
      {
         m_funcData.gameStatus = 3;
         TimeManage.getInstance().remove(addRandomFish);
         TimeManage.getInstance().remove(startTickCount);
         stopRenderAllFish();
      }
      
      public function overGame() : void
      {
         m_funcData.gameStatus = 2;
         TimeManage.getInstance().remove(startTickCount);
      }
      
      private function finishThisPass() : void
      {
         pauseGame();
         m_funcData.gameStatus = 2;
         var _loc1_:int = m_funcData.thisPassScore + m_funcData.score;
         if(_loc1_ > m_funcData.passConfigItem.maxScore)
         {
            PromptControl.getInstance().debugText("超过最大分数");
            _loc1_ = m_funcData.passConfigItem.maxScore;
         }
         while(m_randomArr.length > 0)
         {
            m_randomArr.pop();
         }
         clearAllBuff();
         killAllFish();
         if(m_isWithoutServer)
         {
            m_funcData.score += m_funcData.thisPassScore;
            m_funcData.thisPassScore = 0;
            if(m_funcData.currentPass == 10)
            {
               justFailPass(m_funcData.currentPass + 1);
            }
            else
            {
               justFinishPass(m_funcData.currentPass + 101);
            }
         }
         else
         {
            FishGameSend.requestFinishPass(_loc1_);
            m_funcData.thisPassScore = 0;
         }
      }
      
      private function killAllFish() : void
      {
         while(m_fishVec.length > 0)
         {
            killFish(m_fishVec[m_fishVec.length - 1]);
         }
      }
      
      private function clearAllBuff() : void
      {
         while(m_buffArr.length > 0)
         {
            m_buffArr.pop();
         }
      }
      
      private function startTickCount() : void
      {
         m_funcData.currentTickCount--;
         var _loc4_:int = m_funcData.currentTickCount / 60;
         var _loc3_:int = m_funcData.currentTickCount % 60;
         var _loc1_:String = _loc4_ >= 10 ? (_loc4_ / 10).toString() + (_loc4_ % 10).toString() : "0" + _loc4_.toString();
         var _loc2_:String = _loc3_ >= 10 ? Math.floor(_loc3_ / 10).toString() + (_loc3_ % 10).toString() : "0" + _loc3_.toString();
         m_fishGamePanel.setTickCount(_loc1_ + ":" + _loc2_);
         if(m_funcData.currentTickCount <= 0 && m_funcData.currentPass >= PassConfigData.getInstance().getDicLength())
         {
            overGame();
         }
         if(m_funcData.currentTickCount <= 0)
         {
            finishThisPass();
         }
      }
      
      public function checkTimeEnable() : Boolean
      {
         if(GameData.me.vipStatus == 1)
         {
            return m_funcData.gameTimed < 3;
         }
         return m_funcData.gameTimed < 2;
      }
      
      public function getPassText(param1:int = -1) : String
      {
         var _loc2_:String = null;
         if(param1 == -1)
         {
            param1 = m_funcData.currentPass;
         }
         if(param1 == 0)
         {
            param1 = 1;
         }
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = "第一关";
               break;
            case 1:
               _loc2_ = "第二关";
               break;
            case 2:
               _loc2_ = "第三关";
               break;
            case 3:
               _loc2_ = "第四关";
               break;
            case 4:
               _loc2_ = "第五关";
               break;
            case 5:
               _loc2_ = "第六关";
               break;
            case 6:
               _loc2_ = "第七关";
               break;
            case 7:
               _loc2_ = "已全部通关";
               break;
            case 8:
               _loc2_ = "第九关";
               break;
            case 9:
               _loc2_ = "最后一关";
               break;
            case 10:
               _loc2_ = "第十一关";
         }
         return _loc2_;
      }
      
      public function getYugouX() : Number
      {
         return m_funcData.hitX;
      }
      
      public function getYugouY() : Number
      {
         return m_funcData.hitY;
      }
      
      private function requestFishData() : void
      {
         FishGameSend.requestFishGameData();
      }
      
      public function receiveFishData(param1:int, param2:int, param3:int) : void
      {
         m_funcData.score = param1;
         m_funcData.currentPass = param2;
         m_funcData.gameTimed = param3;
         m_fishGamePanel.readyToUpdateWhenMainData();
      }
      
      public function updateScoreText() : void
      {
         m_fishGamePanel.updateScoreText((m_funcData.thisPassScore + m_funcData.score).toString() + "/" + m_funcData.passConfigItem.score);
      }
      
      public function justFinishPass(param1:int) : void
      {
         m_fishGamePanel.showSuccess();
         FishGameControl.getInstance().openGameDialog("tool");
      }
      
      public function justFailPass(param1:int) : void
      {
         param1 -= 100;
         if(param1 == 8)
         {
            m_fishGamePanel.showSuccess();
            FishGameControl.getInstance().openGameDialog("over",param1);
         }
         else
         {
            m_fishGamePanel.showFail();
            FishGameControl.getInstance().openGameDialog("over",param1);
         }
      }
      
      public function getLeaveTime() : int
      {
         if(GameData.me.vipStatus == 1)
         {
            return 3 - m_funcData.gameTimed;
         }
         return 2 - m_funcData.gameTimed;
      }
      
      public function closeWhenPlaying() : void
      {
      }
      
      public function getFishScoreInfo() : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:PassConfigDataItem = null;
         var _loc1_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:FishConfigDataItem = null;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < 11)
         {
            _loc6_ = 0;
            _loc7_ = PassConfigData.getInstance().getItem(_loc4_ + 1);
            _loc1_ = _loc7_.randomArr;
            _loc5_ = 0;
            while(_loc5_ < _loc1_.length)
            {
               _loc2_ = int(_loc1_[_loc5_]);
               _loc8_ = FishConfigData.getInstance().getItem(_loc2_);
               _loc6_ += _loc8_.score;
               _loc5_++;
            }
            _loc3_ = 0;
            while(_loc3_ < _loc7_.fishStatusVec.length)
            {
               _loc8_ = FishConfigData.getInstance().getItem(_loc7_.fishStatusVec[_loc3_].fishId);
               _loc6_ += _loc8_.score;
               _loc3_++;
            }
            trace("第" + (_loc4_ + 1) + "关","总得分:\t",_loc6_);
            _loc4_++;
         }
      }
      
      public function getFish() : FishItem
      {
         var _loc1_:FishItem = null;
         if(this.m_fishArr.length > 0)
         {
            _loc1_ = this.m_fishArr.pop();
         }
         else
         {
            _loc1_ = new FishItem(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         }
         return _loc1_;
      }
      
      public function recycleFish(param1:FishItem) : void
      {
         param1.alpha = 1;
         param1.visible = true;
         this.m_fishArr.push(param1);
      }
      
      public function get withoutServer() : Boolean
      {
         return m_isWithoutServer;
      }
      
      public function playGameWithoutServer() : void
      {
         m_isWithoutServer = true;
         this.openFishGamePanel();
      }
   }
}

