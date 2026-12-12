package net.protocol.adventure
{
   import cfg.Global;
   import control.gp.GPControl;
   import control.map.MapSwitchControl;
   import control.pass.PassControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import control.sceneAnimation.SceneAnimationControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.delayMsg.DelayMsgControl;
   import func.kingdom.KingdomModule;
   import func.unifyTask.UnifyTaskModule;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.adventureBattle.AdventureBattleControl;
   import ui.evaluate.TeamEvaluateControl;
   import ui.evaluate.TeamEvaluateData;
   import ui.evaluate.TeammateEvaluate;
   import ui.newReward.RewardControl;
   import ui.newReward.RewardItemData;
   import ui.prompt.PromptControl;
   import ui.sceneMovie.AdventureMovie;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public class CallBackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.adventure.CallbackReceiver";
      
      public function CallBackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5447,onAdventureList);
         Gateway.register(5451,onAdventureFinish);
         Gateway.register(5449,onGetAdventureReward);
         Gateway.register(5452,onPreHideBoss);
         Gateway.register(5453,onStartHideBoss);
         Gateway.register(5454,onFinishHideBoss);
         Gateway.register(5487,onChangeTimeLimit);
         Gateway.register(5516,receiveAdventureGoldList);
         Gateway.register(5517,receiveAdventureGold);
         Gateway.register(5528,receiveAdventureMatch);
         Gateway.register(5530,receiveAdventureCancelMatch);
         Gateway.register(8917,receiveDieOfPassTime);
      }
      
      private static function receiveAdventureGold(param1:ByteArray) : void
      {
         var _prop:PropBaseData;
         var recvBuf:ByteArray = param1;
         var showGold:* = function():void
         {
            var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack("恭喜你通关副本，获得以下道具","系统提示");
            _loc1_.yesLabel = "太棒了";
            _loc1_.pustProp(_prop);
            PromptWindowControl.getInstance().prompt(_loc1_);
         };
         var _goldList:Array = AdventureModel.getInstance().goldInfo;
         var _passId:int = recvBuf.readInt();
         var _advData:AdventureData = AdventureModel.getInstance().getDataById(_passId);
         var _gold:int = recvBuf.readInt();
         if(_advData.rewardVec && _advData.rewardVec.length > 0)
         {
            _prop = _advData.rewardVec[0];
            _gold = 1;
         }
         else
         {
            _gold = 0;
         }
         _goldList[_passId] = _gold;
         AdventureModel.getInstance().initGoldInfo();
         AdventureModel.getInstance().resetClearData();
         AdventureMapContorl.getInstance().resetMap();
         if(_gold > 0)
         {
            DelayMsgControl.getInstance().pushOutSceneDelayCallBack(showGold);
         }
      }
      
      private static function receiveAdventureGoldList(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = AdventureModel.getInstance().goldInfo;
         var _loc3_:int = param1.readInt();
         while(_loc3_-- > 0)
         {
            _loc2_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc5_[_loc2_] = _loc4_;
         }
         AdventureModel.getInstance().initGoldInfo();
         AdventureModel.getInstance().resetClearData();
         AdventureMapContorl.getInstance().resetMap();
      }
      
      private static function onAdventureList(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Array = AdventureModel.getInstance().clearList;
         var _loc4_:int = param1.readShort();
         while(_loc4_-- > 0)
         {
            _loc5_ = param1.readInt();
            _loc3_ = param1.readInt();
            if(_loc3_ < 0)
            {
               _loc3_ = 1;
            }
            _loc2_[_loc5_] = _loc3_;
         }
         AdventureModel.getInstance().initEvaluateData();
         UnifyTaskModule.getInstance().resetRecoverList();
         AdventureModel.getInstance().resetClearData();
         switch(AdventureMapContorl.ADVENTURE_MAP_TYPE)
         {
            case 0:
            case 6:
               AdventureMapContorl.getInstance().resetMap();
               break;
            case 1:
               break;
            case 2:
               AdventureBattleControl.getInstance().resetMap();
         }
         KingdomModule.getInstance().update();
         RoomControl.getInstance().refresh();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("ADVENTURE_UPDATE_LISET"));
      }
      
      private static function onAdventureFinish(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc21_:int = 0;
         var _loc16_:int = 0;
         var _loc14_:int = 0;
         var _loc9_:TeammateEvaluate = null;
         var _loc15_:int = 0;
         PromptControl.getInstance().debugText("收到冒险的通关评价！");
         var _loc2_:int = param1.readByte();
         var _loc5_:int = param1.readInt();
         var _loc23_:int = param1.readInt();
         var _loc20_:int = param1.readInt();
         var _loc17_:int = param1.readInt();
         var _loc25_:int = param1.readInt();
         var _loc6_:int = int(param1.readUnsignedInt());
         var _loc27_:int = int(param1.readUnsignedInt());
         var _loc26_:int = int(param1.readUnsignedInt());
         var _loc13_:int = int(param1.readUnsignedInt());
         var _loc7_:Vector.<TeammateEvaluate> = new Vector.<TeammateEvaluate>();
         _loc15_ = 0;
         while(_loc15_ < _loc13_)
         {
            _loc9_ = new TeammateEvaluate();
            _loc9_.playerId = param1.readInt();
            _loc9_.bossDamage = param1.readInt();
            _loc9_.monsterDamage = param1.readInt();
            _loc9_.hitnum = param1.readInt();
            _loc9_.base_exp = param1.readInt();
            _loc9_.evaluate_exp = param1.readInt();
            _loc9_.team_exp = param1.readInt();
            _loc9_.sum_exp = param1.readInt();
            trace(_loc9_.playerId,"经验奖励",_loc9_.base_exp,_loc9_.evaluate_exp,_loc9_.team_exp,_loc9_.sum_exp);
            _loc7_.push(_loc9_);
            if(_loc9_.playerId == GameData.g_id)
            {
               _loc3_ = _loc9_.base_exp;
               _loc21_ = _loc9_.evaluate_exp;
               _loc16_ = _loc9_.team_exp;
               _loc14_ = _loc9_.sum_exp;
            }
            _loc15_++;
         }
         var _loc12_:int = int(param1.readUnsignedInt());
         var _loc19_:Boolean = param1.readByte() == 0;
         TeamEvaluateControl.getInstance().showReward = _loc19_;
         var _loc22_:Boolean = Boolean(AdventureModel.getInstance().clearNewAdventure());
         var _loc10_:Array = [1,0,2,3];
         var _loc24_:TeamEvaluateData = new TeamEvaluateData(_loc10_,false,_loc22_,true);
         _loc24_.setItem(1,_loc12_,_loc23_);
         _loc24_.setItem(0,_loc26_,_loc5_);
         _loc24_.setItem(2,_loc6_,_loc17_);
         _loc24_.setItem(3,_loc27_,_loc20_);
         _loc24_.modeDescribe = "";
         _loc24_.totalEvaluate = _loc25_;
         _loc24_.teammateDataVec = _loc7_;
         _loc24_.setEnergy(_loc3_,_loc21_,_loc16_);
         TeamEvaluateControl.getInstance().initData(_loc24_);
         if(PassControl.getInstance().cachePassData.id % 10 == 1)
         {
            TeamEvaluateControl.getInstance().showAdventureEvaluate();
         }
         PassControl.getInstance().isSuccess = true;
         PassControl.getInstance().cachePassData.endTime = _loc12_;
         var _loc18_:PassData = GameData.g_passKeyBox.getValue(PassControl.getInstance().cachePassData.id) as PassData;
         var _loc4_:String = "未知";
         if(_loc18_)
         {
            _loc4_ = _loc18_.name;
         }
         var _loc11_:String = MapSwitchControl.getInstance().getBattleSoulDetail();
         var _loc8_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "passTime":_loc12_,
            "memberCount":_loc13_,
            "adventureId":PassControl.getInstance().cachePassData.id,
            "passName":_loc4_,
            "soulDetail":_loc11_,
            "account":GameData.me.account.toString(),
            "createTime":GameData.g_createTime.toString(),
            "GpLvl":GPControl.getInstance().myGPData.vipLevel,
            "GpDay":GPControl.getInstance().myGPData.vipDays
         });
         ReportLogUtils.send(_loc8_,"PassAdventureTime");
         MapSwitchControl.getInstance().createPassSendData();
      }
      
      private static function onGetAdventureReward(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         if(_loc2_ == 1)
         {
            return;
         }
         var _loc7_:int = param1.readByte();
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc6_:int = param1.readByte();
         PromptControl.getInstance().debugText("收到冒险奖励信息！itemId[" + _loc4_ + "]itemCount[" + _loc9_ + "]");
         var _loc3_:RewardItemData = new RewardItemData();
         _loc3_._index = _loc7_;
         var _loc10_:PropBaseData = GameData.g_propList.getProp(_loc4_);
         _loc10_.curHeapNum = _loc9_;
         _loc3_._propData = _loc10_;
         _loc3_._doubleReward = _loc6_;
         var _loc8_:PlayerData = GameData.g_playerList.getPlayer(_loc5_);
         if(_loc8_)
         {
            _loc3_._playerName = _loc8_.name;
         }
         else
         {
            _loc3_._playerName = "没找到玩家";
         }
         RewardControl.getInstance().pushRewardItemAndFlip(_loc3_);
         if(_loc5_ == GameData.me.id)
         {
            RewardControl.getInstance().showDamageExtraReward();
         }
      }
      
      private static function onPreHideBoss(param1:ByteArray) : void
      {
         PromptControl.getInstance().debugText("战鬼出没！(收到服务器发来的隐藏boss协议)");
         PassControl.getInstance().isSuccess = false;
         if(SceneAnimationControl.getInstance().state == 2)
         {
            AdventureMovie.setType(0);
            AdventureMovie.play(0,200000,500);
         }
         else
         {
            Global.g_LocalEvents.addEventListener("SLOW_DOWN_ANIMATION_OVER",onAnimationOpen);
         }
      }
      
      private static function onAnimationOpen(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("SLOW_DOWN_ANIMATION_OVER",onAnimationOpen);
         AdventureMovie.setType(0);
         AdventureMovie.play(0,200000,500);
      }
      
      private static function onStartHideBoss(param1:ByteArray) : void
      {
         PromptControl.getInstance().debugText("战鬼战斗开始");
         AdventureMovie.getInstance().startClear();
      }
      
      private static function onFinishHideBoss(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc2_:int = param1.readByte();
         if(_loc2_ == 0)
         {
            _loc3_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc5_ = GameData.g_propList.getProp(_loc3_);
            _loc5_.curHeapNum = _loc4_;
            RewardControl.getInstance().showRewardHint(_loc5_);
            PromptControl.getInstance().debugText("Boss挑战成功，获得物品:[" + _loc3_ + "]*" + _loc4_);
            PassControl.getInstance().isSuccess = true;
         }
         else
         {
            PromptControl.getInstance().debugText("Boss挑战失败");
         }
      }
      
      private static function onChangeTimeLimit(param1:ByteArray) : void
      {
         readTimeLimit(param1);
         var _loc2_:Boolean = Boolean(ByteArrayUtilsForRead.readBoolean(param1));
         if(_loc2_)
         {
            DateManage.getInstance().setHoliday(true);
            GameData.holiday = true;
         }
         else
         {
            DateManage.getInstance().setHoliday(false);
            GameData.holiday = false;
         }
      }
      
      private static function readTimeLimit(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc2_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         while(_loc4_-- > 0)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc3_ = [];
            _loc6_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            while(_loc6_-- > 0)
            {
               _loc7_ = [];
               _loc2_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
               while(_loc2_-- > 0)
               {
                  _loc7_.push(ByteArrayUtilsForRead.readUnsignedInt(param1));
               }
               _loc3_.push(_loc7_);
            }
            AdventureModel.getInstance().changeDataLimitTime(_loc5_,_loc3_);
         }
      }
      
      private static function readTimeLimitFromTable(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         var _loc6_:Array = null;
         var _loc2_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         while(_loc4_-- > 0)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc3_ = [];
            _loc6_ = [];
            _loc2_ = 4;
            while(_loc2_-- > 0)
            {
               _loc6_.push(ByteArrayUtilsForRead.readUnsignedInt(param1));
            }
            _loc3_.push(_loc6_);
            AdventureModel.getInstance().changeDataLimitTime(_loc5_,_loc3_);
         }
      }
      
      private static function receiveAdventureMatch(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("成功");
               AdventureMapContorl.getInstance().isRequestMatch = true;
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("开启时间错误");
               AdventureMapContorl.getInstance().isRequestMatch = false;
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("已在匹配中");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("在副本,pk或房间中");
               AdventureMapContorl.getInstance().isRequestMatch = false;
               break;
            case 4:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("玩家不符合副本配的条件(如武魂等级等)");
               AdventureMapContorl.getInstance().isRequestMatch = false;
         }
      }
      
      private static function receiveAdventureCancelMatch(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("成功");
               AdventureMapContorl.getInstance().isRequestMatch = false;
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("没在匹配");
               AdventureMapContorl.getInstance().isRequestMatch = false;
         }
      }
      
      private static function receiveDieOfPassTime(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - 1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("您此次天命兽副本已死亡超过1分钟，无法获取奖励");
         }
      }
   }
}

