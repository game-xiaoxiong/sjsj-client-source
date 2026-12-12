package control.obstacleMonster
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.RenderControl;
   import control.TweenControl;
   import control.buff.BuffControl;
   import control.data.DataActionControl;
   import control.data.DataMonsterControl;
   import control.data.DataSkillControl;
   import control.map.MapControl;
   import control.map.MapTransportControl;
   import control.player.RolePlayerControl;
   import control.prompt.PromptWindowControl;
   import data.BuffData;
   import data.GameData;
   import data.MonsterData;
   import data.PlayerData;
   import data.map.MonsterInfo;
   import data.skill.SkillData;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import func.rewardBubble.RewardBubbleControl;
   import func.starExtr.ParkourInfo;
   import func.starExtr.StarExtrController;
   import net.protocol.horse.HorseSend;
   import net.protocol.map.Send;
   import net.protocol.nightmare.NightmareSend;
   import net.protocol.star4Extr.StarExtrSend;
   import render.role.ObstacleMonster;
   import ui.activity.PromptMsgCanCallBack;
   import ui.map.BossPointArrow;
   import ui.prompt.PromptControl;
   import utils.HitTestMath;
   
   public class ObstacleMonsterController implements ITween
   {
      
      private static var g_instance:ObstacleMonsterController;
      
      private var m_teleport:int = -1;
      
      private var m_score:int;
      
      private var m_scoreBackup:String;
      
      private var m_scorePanel:ObstacleMonsterScore;
      
      private var m_HPBar:ParkourSelfHP;
      
      private var m_isStart:Boolean;
      
      private var m_parkourInfo:ParkourInfo;
      
      private var m_monList:Dictionary;
      
      private var m_monCount:int;
      
      private var m_monId:int;
      
      private var m_testSkillData:SkillData;
      
      private var m_selfInfo:ParkourSelfData;
      
      private var m_timeCount:int;
      
      private var m_timeTotal:int;
      
      private var m_createList:Array;
      
      private var m_monIndex:int;
      
      private var m_record:Array;
      
      private var m_rewarded:Boolean;
      
      public function ObstacleMonsterController()
      {
         super();
         initData();
      }
      
      public static function getInstance() : ObstacleMonsterController
      {
         if(!g_instance)
         {
            g_instance = new ObstacleMonsterController();
         }
         return g_instance;
      }
      
      public function set teleport(param1:int) : void
      {
         m_teleport = param1;
      }
      
      public function set score(param1:int) : void
      {
         m_score = param1;
         m_scoreBackup = (param1 / 4399).toString();
      }
      
      public function get score() : int
      {
         if(m_scoreBackup != (m_score / 4399).toString())
         {
            m_score = Number(m_scoreBackup) * 4399;
            PromptControl.getInstance().debugText("改你妹的内存啊");
         }
         return m_score;
      }
      
      private function resetPanelVisible() : void
      {
         if(!m_scorePanel)
         {
            m_scorePanel = new ObstacleMonsterScore();
         }
         if(!m_HPBar)
         {
            m_HPBar = new ParkourSelfHP();
            m_HPBar.x = 50;
            m_HPBar.y = 70;
         }
         m_HPBar.HP = m_selfInfo.HP;
         m_scorePanel.parkourType = m_parkourInfo.passType;
         m_scorePanel.maxScore = m_parkourInfo.passScore;
      }
      
      private function setPanelScore(param1:int) : void
      {
         m_scorePanel.score = param1;
      }
      
      private function initData() : void
      {
         m_selfInfo = new ParkourSelfData();
         m_monList = new Dictionary();
         m_testSkillData = new SkillData();
         m_testSkillData.rangeX = 100;
         m_testSkillData.rangeY = 50;
         m_testSkillData.rangeZ = 150;
         m_testSkillData.x = -50;
         m_testSkillData.y = -25;
         m_testSkillData.z = -40;
         this.score = 0;
      }
      
      public function start() : void
      {
         if(!m_isStart)
         {
            m_parkourInfo = StarExtrController.instance.getPassInfoByPassID(MapControl.getInstance().mapData.id);
            if(!m_parkourInfo)
            {
               return;
            }
            m_isStart = true;
            m_rewarded = false;
            m_monCount = 0;
            m_monId = 0;
            m_timeTotal = 0;
            this.score = 0;
            m_selfInfo.reset();
            this.resetPanelVisible();
            this.setPanelScore(0);
            m_scorePanel.show();
            m_HPBar.show();
            m_record = [];
            TweenControl.getInstance().addTween(this);
            RolePlayerControl.getInstance().setOtherPlayerVisible(false);
         }
      }
      
      public function stop() : void
      {
         if(m_isStart)
         {
            m_isStart = false;
            m_scorePanel.hide();
            m_HPBar.hide();
            m_createList = null;
            TweenControl.getInstance().removeTween(this);
            RolePlayerControl.getInstance().setOtherPlayerVisible(true);
            this.clearAll();
         }
      }
      
      public function startOrStop() : void
      {
         if(m_isStart)
         {
            this.stop();
         }
         else
         {
            this.start();
         }
      }
      
      private function addMonster(param1:ObstacleMonsterData) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc3_:MonsterInfo = DataMonsterControl.getInstance().getMonInfo(param1.classId);
         if(!_loc3_)
         {
            return;
         }
         var _loc2_:MonsterData = new MonsterData();
         _loc2_.y = param1.originY;
         _loc2_.x = param1.originX;
         _loc2_.h = param1.originH;
         _loc2_.panelDir = param1.dir;
         _loc2_.dir = param1.dir;
         _loc2_.speedX = staticCFG.currentMoveXSpeed * param1.speed;
         _loc2_.actID = 2;
         _loc2_.name = _loc3_.name;
         _loc2_.id = m_monId;
         _loc2_.classID = param1.classId;
         _loc2_.social = GameData.me.social;
         var _loc4_:ObstacleMonster = new ObstacleMonster(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         _loc4_.reset(_loc2_);
         _loc4_.obsMonData = param1;
         m_monList[m_monId] = _loc4_;
         m_monId = m_monId + 1;
         m_monCount = m_monCount + 1;
         RenderControl.getInstance().addItem(_loc4_);
         staticCFG.pushSpriteList(_loc4_);
         Global.g_SceneManager.addChildToScene(_loc4_,3);
      }
      
      private function removeMonster(param1:int) : void
      {
         if(m_monList.hasOwnProperty(param1))
         {
            staticCFG.popSpriteList(m_monList[param1]);
            RenderControl.getInstance().removeItem(m_monList[param1]);
            m_monList[param1].destroy();
            delete m_monList[param1];
            m_monCount = m_monCount - 1;
         }
      }
      
      public function clearAll() : void
      {
         for each(var _loc1_:ObstacleMonster in m_monList)
         {
            removeMonster(_loc1_.data.id);
         }
      }
      
      public function refresh(param1:int) : void
      {
         if(m_selfInfo.noHurtTime > 0)
         {
            m_selfInfo.noHurtTime -= param1;
         }
         if(GameData.me.pauseTime > 0)
         {
            for each(var _loc2_:ObstacleMonster in m_monList)
            {
               if(_loc2_.obsMonData.effect[0] != 1)
               {
                  _loc2_.data.x += _loc2_.data.speedX * param1 * _loc2_.data.dir;
                  if(HitTestMath.testSkillCube(GameData.me,_loc2_.data,m_testSkillData))
                  {
                     this.takeEffect(_loc2_.obsMonData,_loc2_.x,_loc2_.y);
                     this.removeMonster(_loc2_.data.id);
                  }
                  else if(_loc2_.data.x < 0 || _loc2_.data.x > 1000)
                  {
                     this.removeMonster(_loc2_.data.id);
                  }
               }
            }
            return;
         }
         for each(_loc2_ in m_monList)
         {
            _loc2_.data.x += _loc2_.data.speedX * param1 * _loc2_.data.dir;
            if(HitTestMath.testSkillCube(GameData.me,_loc2_.data,m_testSkillData))
            {
               this.takeEffect(_loc2_.obsMonData,_loc2_.x,_loc2_.y);
               this.removeMonster(_loc2_.data.id);
            }
            else if(_loc2_.data.x < 0 || _loc2_.data.x > 1000)
            {
               this.removeMonster(_loc2_.data.id);
            }
         }
         this.checkCreateMonster(param1);
         if(m_monCount <= 0 && !checkShouldCreate())
         {
            this.requestReward();
            this.somebodyEndGame(GameData.g_id);
         }
         if(m_selfInfo.HP <= 0)
         {
            requestReward();
            this.somebodyEndGame(GameData.g_id);
         }
      }
      
      private function takeEffect(param1:ObstacleMonsterData, param2:Number, param3:Number) : void
      {
         var _loc4_:BuffData = null;
         if(m_selfInfo.noHurtTime > 0)
         {
            if(param1.effect[0] != 1)
            {
               return;
            }
         }
         switch(param1.effect[0])
         {
            case 1:
               this.score += param1.effect[1];
               switch(m_parkourInfo.passType - 1)
               {
                  case 0:
                     RewardBubbleControl.getInstance().addBubble(30088,param1.effect[1],new Point(param2,param3),2,new Point(706,32),updatePanelScore);
                     break;
                  case 1:
                     RewardBubbleControl.getInstance().addBubble(30120,param1.effect[1],new Point(param2,param3),2,new Point(10,25),updatePanelScore);
                     break;
                  case 2:
                     RewardBubbleControl.getInstance().addBubble(30130,param1.effect[1],new Point(param2,param3),2,new Point(706,32),updatePanelScore);
               }
               break;
            case 2:
               _loc4_ = DataSkillControl.getInstance().readBuffCFG(param1.effect[1]);
               if(_loc4_)
               {
                  BuffControl.getInstance().addBuff(_loc4_.id,GameData.g_id,0,0,_loc4_.totalTime);
               }
               else
               {
                  BuffControl.getInstance().addBuff(param1.effect[1],GameData.g_id,0,0,1000);
               }
               break;
            case 3:
               GameData.me.actID = 9;
               m_selfInfo.HP -= param1.effect[1];
               m_HPBar.HP = m_selfInfo.HP;
               break;
            case 4:
               m_selfInfo.noHurtTime = param1.effect[1];
               BuffControl.getInstance().addBuff(12160,GameData.g_id,0,0,param1.effect[1]);
         }
      }
      
      private function updatePanelScore() : void
      {
         this.setPanelScore(m_score);
      }
      
      private function checkShouldCreate() : Boolean
      {
         switch(m_parkourInfo.passType - 1)
         {
            case 0:
            case 2:
               if(m_timeTotal >= m_parkourInfo.passTime)
               {
                  return false;
               }
               return true;
            case 1:
               if(this.score >= m_parkourInfo.passScore)
               {
                  return false;
               }
               return true;
            default:
               return false;
         }
      }
      
      public function checkCreateMonster(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         m_timeTotal += param1;
         if(!checkShouldCreate())
         {
            return;
         }
         if(!m_createList || m_monIndex >= m_createList.length)
         {
            if(!m_createList)
            {
               m_timeCount = param1 - 2000;
            }
            _loc3_ = m_parkourInfo.getOnce();
            m_createList = ObstacleConfig.getInstance().getMonList(_loc3_);
            if(!m_createList)
            {
               PromptControl.getInstance().debugText("ObstacleCreator配置不存在：" + _loc3_);
               return;
            }
            m_monIndex = 0;
            m_timeCount = param1;
         }
         else
         {
            m_timeCount += param1;
         }
         var _loc2_:Array = m_createList[m_monIndex];
         if(m_timeCount >= _loc2_[0])
         {
            _loc4_ = 1;
            while(_loc4_ < _loc2_.length)
            {
               this.addMonster(ObstacleConfig.getInstance().getMonInfo(_loc2_[_loc4_]));
               _loc4_++;
            }
            m_timeCount -= _loc2_[0];
            m_monIndex = m_monIndex + 1;
         }
      }
      
      public function checkGameEnd(param1:Boolean = false) : void
      {
         if(!m_isStart && !param1)
         {
            return;
         }
         if(checkGameEndByRecord())
         {
            if(m_teleport != -1)
            {
               MapTransportControl.getInstance().showTransport(m_teleport);
               BossPointArrow.getBossPointArrow().start();
               m_teleport = -1;
            }
         }
      }
      
      public function somebodyEndGame(param1:int) : void
      {
         m_record[param1] = true;
         this.checkGameEnd(true);
      }
      
      private function checkGameEndByRecord() : Boolean
      {
         if(m_record[GameData.g_id] != true)
         {
            return false;
         }
         for each(var _loc1_:PlayerData in GameData.g_playerList)
         {
            if(m_record[_loc1_.id] != true)
            {
               return false;
            }
         }
         return true;
      }
      
      public function requestReward(param1:Boolean = false) : void
      {
         if(!m_parkourInfo || m_rewarded)
         {
            return;
         }
         this.stop();
         m_rewarded = true;
         switch(m_parkourInfo.passType - 1)
         {
            case 0:
               requestMaChaoReward();
               break;
            case 1:
               if(param1)
               {
                  sendData();
                  return;
               }
               if(this.score >= m_parkourInfo.passScore)
               {
                  requestCaoCaoMaRewardSuccess();
               }
               else
               {
                  requestCaoCaoMaRewardFailed();
               }
               break;
            case 2:
               requestNightmareReward();
         }
      }
      
      private function requestNightmareReward() : void
      {
         NightmareSend.requestNightmarePassBattleReward(score);
      }
      
      private function requestMaChaoReward() : void
      {
         Send.sendEndGameSelf();
         var _loc3_:Number = this.score / m_parkourInfo.passScore;
         if(_loc3_ > 1)
         {
            _loc3_ = 1;
         }
         var _loc1_:Array = [];
         for each(var _loc2_:Array in m_parkourInfo.rewardList)
         {
            _loc1_.push([_loc2_[0],int(_loc2_[1] * _loc3_)]);
         }
         StarExtrSend.requestAddStarReward(_loc1_);
      }
      
      private function requestCaoCaoMaRewardSuccess() : void
      {
         var _loc2_:String = "小武将，你已经收集齐" + m_parkourInfo.passScore + "个雷电之力";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"系统提示",3,sendData);
         _loc1_.yesLabel = "退出副本";
         _loc1_.tipContent = "快去看看有没有奖励吧~";
         _loc1_.noCallBack = sendData;
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function requestCaoCaoMaRewardFailed() : void
      {
         var _loc2_:String = "小武将，你收集了" + this.score + "个雷电之力，未能达到通关要求";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"系统提示",3,sendData);
         _loc1_.yesLabel = "再接再厉";
         _loc1_.noCallBack = sendData;
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function sendData() : void
      {
         HorseSend.requestHorsePassBattleData(this.score);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

