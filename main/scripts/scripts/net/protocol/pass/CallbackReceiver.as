package net.protocol.pass
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.CheckHallControl;
   import control.data.DataBackpackControl;
   import control.map.MapSwitchControl;
   import control.pass.PassControl;
   import control.pass.alive.AlivePanelControl;
   import control.pass.normalPass.NormalPassData;
   import control.player.RoleMonsterControl;
   import control.player.RolePlayerControl;
   import control.room.RoomControl;
   import control.ui.ChatControl;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.LogOnData;
   import data.passData.ComPassData;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import data.reward.REWARD_DATA;
   import data.skill.SkillData;
   import event.GameEvent;
   import event.LocalEvent;
   import event.RewardEvent;
   import flash.utils.ByteArray;
   import func.changesoul.ChangeSoulControl;
   import func.fengwubattle.FengWuController;
   import func.sportGameThird.SportGameThirdControl;
   import func.survivalChallenge.SurvivalChallengeControl;
   import net.Gateway;
   import render.role.Monster;
   import render.sceneEffect.DoubleHitEffect;
   import ui.log.LogManager;
   import ui.prompt.PromptControl;
   import ui.reward.EvaluateAndRewardControl;
   import ui.sceneMovie.SceneMovieControl;
   import utils.ByteArrayUtilsForRead;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "net.protocol.pass.CallbackReceiver2";
      
      public static const str:String = "Can\'t found a Pass which id is {0},please check pass.xml!";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5377,getPassList);
         Gateway.register(5387,passResult);
         Gateway.register(5394,selfDeathInPass);
         Gateway.register(5395,initPassData);
         Gateway.register(807,synAI);
         Gateway.register(5396,otherReward);
         Gateway.register(5397,recvKillCount);
         Gateway.register(5398,receiveGetPassReward);
         Gateway.register(5399,receiveMemberLeave);
         Gateway.register(5404,onGetHitNum);
         Gateway.register(286,receiveLogin);
         Gateway.register(5405,receivePassRewardErr);
         Gateway.register(5406,informMemberDead);
         Gateway.register(5411,receiveUpreselPass);
         Gateway.register(5445,onOpenHunter);
         Gateway.register(1319,onClearCoolDown);
         Gateway.register(5492,onPassEvent);
         Gateway.register(832,receiveSurvivalInfo);
         Gateway.register(8374,receiveFengWuRank);
         Gateway.register(5512,receiveDelPassTime);
         Gateway.register(5514,receiveSpecialPassInfo);
         Gateway.register(6150,receiveAdventureFail);
         Gateway.register(5583,receiveAdventureProtrctList);
         Gateway.register(1621,receivePassLineCd);
         Gateway.register(5587,receiveNextSceneFail);
      }
      
      public static function receiveNextSceneFail(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         MapSwitchControl.getInstance().isStartToSwitch = false;
         PassControl.getInstance().isSendNextPass = false;
         RolePlayerControl.getInstance().limitMeWhenSwitchMap(false);
      }
      
      public static function onClearCoolDown(param1:ByteArray) : void
      {
         var _loc5_:Array = null;
         var _loc4_:SkillData = null;
         var _loc7_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc2_:SkillData = GameData.g_skillList.getSkill(_loc6_);
         if(_loc2_)
         {
            _loc2_.coolTime = 0;
            if(_loc2_.isCommonCoolDown)
            {
               _loc5_ = GameData.g_skillKeyBox.getValue(_loc2_.group);
               for each(var _loc3_:int in _loc5_)
               {
                  _loc4_ = GameData.g_skillList.getSkill(_loc3_);
                  _loc7_ = [10181,10183,10041,10209,10304,10405,10406];
                  if(_loc7_.indexOf(GameData.me.soulID) < 0 && _loc4_.id != 26600104 && _loc4_.id != 266001042)
                  {
                     _loc4_.coolTime = 0;
                  }
                  else if(_loc4_.isCommonCoolDown)
                  {
                     _loc4_.coolTime = 0;
                  }
               }
            }
         }
         PromptControl.getInstance().debugText("施放技能失败");
      }
      
      public static function receiveUpreselPass(param1:ByteArray) : void
      {
         GameData.me.reRwardCount = param1.readInt();
      }
      
      public static function receivePassRewardErr(param1:ByteArray) : void
      {
         PassControl.getInstance().rewardInEmail();
      }
      
      public static function receiveLogin(param1:ByteArray) : void
      {
         var _loc2_:String = param1.readUTF();
         trace("ST_GUEST_LOGIN " + _loc2_);
         LogOnData.userName = _loc2_;
         LogOnData.passWord = "";
      }
      
      public static function receiveMemberLeave(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         NormalPassData.memberLeave(_loc2_);
      }
      
      public static function receiveGetPassReward(param1:ByteArray) : void
      {
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc6_:int = int(param1.readUnsignedInt());
         var _loc2_:String = "";
         var _loc7_:PropBaseData = GameData.g_propList.getProp(_loc3_);
         if(_loc7_ == null)
         {
            LogManager.logTrace("net.protocol.pass.CallbackReceiver2","otherReward 物品基本信息找不到");
            return;
         }
         if(_loc7_.quality < 4)
         {
            return;
         }
         var _loc5_:PropBaseData = DataBackpackControl.getInstance().getProp(_loc6_);
         var _loc4_:Array = [];
         _loc4_.push(PassControl.getInstance().cachePassData.getDegreeStr());
         _loc4_.push(PassControl.getInstance().cachePassData.name);
         _loc4_.push(_loc5_.name);
         _loc2_ += ChatControl.getInstance().makeUserDefinedMsg(310,_loc4_);
         ChatControl.getInstance().sendUserDefinedChannelMsg(10,_loc2_,_loc5_);
      }
      
      public static function recvKillCount(param1:ByteArray) : void
      {
         var _loc3_:int = int(param1.readUnsignedByte());
         var _loc2_:int = int(param1.readUnsignedInt());
         if(_loc3_ == 0)
         {
            PassControl.getInstance().follow.curKillBoss = _loc2_;
         }
         else
         {
            PassControl.getInstance().follow.curKillMonster = _loc2_;
         }
         PassControl.getInstance().onMonsterDeath(null);
      }
      
      public static function otherReward(param1:ByteArray) : void
      {
         var _loc4_:int = int(param1.readUnsignedInt());
         if(_loc4_ != GameData.me.id)
         {
            return;
         }
         var _loc2_:int = int(param1.readUnsignedInt());
         var _loc5_:int = int(param1.readUnsignedInt());
         var _loc3_:int = int(param1.readUnsignedByte());
         trace("receive");
         if(GameData.me.id == _loc4_)
         {
            GameData.g_rewardData.resetItemList(_loc2_,_loc5_,_loc3_);
            Global.g_LocalEvents.dispatchEvent(new RewardEvent(RewardEvent.openRewardBox));
         }
      }
      
      public static function synAI(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readByte();
         var _loc4_:Monster = RoleMonsterControl.getInstance().getMonster(_loc3_) as Monster;
         if(_loc4_ == null)
         {
            return;
         }
         _loc4_.aiState = _loc2_;
      }
      
      public static function initPassData(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:Vector.<int> = undefined;
         var _loc7_:int = 0;
         GameData.me.reRwardCount = 0;
         PassControl.getInstance().cachePassId(param1.readInt());
         NormalPassData.memberCount = param1.readInt();
         NormalPassData.setDeathCount(param1.readInt());
         PassControl.getInstance().follow.allMonster = param1.readInt();
         PassControl.getInstance().follow.allBoss = param1.readInt();
         ChangeSoulControl.getInstance().resetSoul();
         DoubleHitEffect.getInstance().resetMaxHitNum();
         CheckHallControl.getInstance().updateMap();
         var _loc11_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         if(_loc9_ != 0)
         {
            _loc3_ = [];
            _loc4_ = 0;
            while(_loc4_ < _loc9_)
            {
               _loc10_ = param1.readInt();
               _loc2_ = param1.readInt();
               _loc8_ = [];
               _loc6_ = 0;
               while(_loc6_ < _loc2_)
               {
                  _loc5_ = param1.readInt();
                  _loc12_ = param1.readInt();
                  _loc13_ = new Vector.<int>();
                  _loc7_ = 0;
                  while(_loc7_ < _loc12_)
                  {
                     _loc13_.push(param1.readInt());
                     _loc7_++;
                  }
                  _loc8_[_loc5_] = _loc13_;
                  _loc6_++;
               }
               _loc3_[_loc10_] = _loc8_;
               _loc4_++;
            }
            PassControl.getInstance().receiveEventParam(_loc3_);
         }
      }
      
      public static function selfDeathInPass(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         if(staticCFG.currentFightArea == 4)
         {
            _loc2_ = DoubleHitEffect.getInstance().maxHitNum;
            Send.sendHitNum(_loc2_);
         }
         GameData.me.isDead = true;
         GameData.me.HP = 0;
         var _loc4_:int = param1.readShort();
         if(_loc4_ == 1)
         {
            PromptControl.getInstance().debugText("已经复活一次了");
            return;
         }
         var _loc3_:PassData = PassControl.getInstance().cachePassData;
         if(SportGameThirdControl.getInstance().dataChiBi.checkIsChiBi(_loc3_))
         {
            SportGameThirdControl.getInstance().dataChiBi.oneDead();
            PromptControl.getInstance().debugText("烽火赤壁，无法复活");
         }
         else if(_loc3_.id == 181401 || _loc3_.id == 181411 || _loc3_.id == 181421)
         {
            PromptControl.getInstance().debugText("时空回廊，无法复活");
         }
         else if(_loc3_.id == 181432 || _loc3_.id == 181441)
         {
            PromptControl.getInstance().debugText("无法复活");
         }
         else
         {
            AlivePanelControl.getInstance().openPanel();
         }
      }
      
      public static function passResult(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         if(_loc2_ == 0)
         {
            SceneMovieControl.getInstance().addSceneMovie("SJ_Pass_Fail");
            return;
         }
         AlivePanelControl.getInstance().closeSos();
         if(!GameData.g_rewardData)
         {
            GameData.g_rewardData = new REWARD_DATA();
         }
         var _loc4_:REWARD_DATA = GameData.g_rewardData;
         _loc4_.setData(param1);
         _loc4_.passTime = Number(PassControl.getInstance().follow.getExpendTime(true));
         if(staticCFG.GameArea != 1)
         {
            EvaluateAndRewardControl.getInstance().showNewRewardPanel(_loc4_);
            EvaluateAndRewardControl.getInstance().cacheTeamData(_loc4_);
         }
         GameData.g_comPassList.onPassPass(PassControl.getInstance().cachePassData.id);
         var _loc3_:String = "恭喜您通过关卡 " + PassControl.getInstance().cachePassData.name;
         _loc3_ += PassControl.getInstance().cachePassData.getDegreeStr();
         _loc3_ += " 难度";
         ChatControl.getInstance().addChatStrMsg(_loc3_);
         Global.g_LocalEvents.dispatchEvent(new GameEvent("DREAM_PASS"));
         PassControl.getInstance().isSuccess = true;
      }
      
      public static function getPassList(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ComPassData = null;
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc5_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = new ComPassData();
            _loc2_.passId = param1.readInt();
            _loc2_.finishCount = param1.readInt();
            _loc2_.finishTimeNum = param1.readUnsignedInt();
            if(_loc2_.passData == null)
            {
               LogManager.logTrace("net.protocol.pass.CallbackReceiver2","得到通关的关卡，未能找到静态数据 " + _loc2_.passId);
            }
            else
            {
               _loc5_.push(_loc2_);
            }
            _loc4_++;
         }
         GameData.g_comPassList.init(_loc5_);
      }
      
      public static function informMemberDead(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         NormalPassData.setDeathCount(_loc2_);
      }
      
      public static function onGetHitNum(param1:ByteArray) : void
      {
         DoubleHitEffect.getInstance().sendMaxHitNum();
      }
      
      public static function onOpenHunter(param1:ByteArray) : void
      {
         if(!GameData.g_rewardData)
         {
            GameData.g_rewardData = new REWARD_DATA();
         }
         var _loc3_:REWARD_DATA = GameData.g_rewardData;
         var _loc2_:int = param1.readInt();
         _loc3_.receiveNewHunterScene(_loc2_);
      }
      
      public static function onPassEvent(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         PassControl.getInstance().receivePassEvent(_loc3_,[_loc4_,_loc2_,_loc5_]);
      }
      
      public static function receiveSurvivalInfo(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc9_.push([_loc7_,_loc10_]);
            _loc6_++;
         }
         SurvivalChallengeControl.getInstance().receiveSurvivalData(_loc9_,_loc4_,_loc5_,_loc8_,_loc2_);
      }
      
      public static function receiveFengWuRank(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         FengWuController.getInstance().receiveFengWuData(_loc2_,_loc3_,_loc4_);
      }
      
      public static function receiveDelPassTime(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         PassControl.getInstance().receiveDelayEnterTime(_loc2_);
      }
      
      public static function receiveSpecialPassInfo(param1:ByteArray) : void
      {
         RoomControl.getInstance().receiveSpecialPassInfo(700001,ByteArrayUtilsForRead.readInt(param1));
         RoomControl.getInstance().receiveSpecialPassInfo(710001,ByteArrayUtilsForRead.readInt(param1));
      }
      
      public static function receiveAdventureFail(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         MapSwitchControl.getInstance().createPassSendData(2);
      }
      
      public static function receiveAdventureProtrctList(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = param1.readInt();
         var _loc6_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc3_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc6_[_loc3_] = _loc2_;
            _loc4_++;
         }
         AdventureModel.getInstance().m_protectRewardList = _loc6_;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("ADVENTURE_UPDATE_LISET"));
      }
      
      public static function receivePassLineCd(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         GameData.g_SkillCd = _loc2_;
      }
   }
}

