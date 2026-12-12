package net.protocol.pkWheel
{
   import data.GameData;
   import flash.utils.ByteArray;
   import func.PKRace.PKRaceControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   
   public final class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.pkWheel.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(28769,receivePKWheelInfo);
         Gateway.register(28767,receiveUpdateWheelInfo);
         Gateway.register(28770,receivePKWheelBox);
         Gateway.register(28772,receivePKWheelBanSoulInfo);
         Gateway.register(28774,receivePKWheelSoulVote);
         Gateway.register(28776,receivePKWheelRaceBaseInfo);
         Gateway.register(28778,receivePKWheelSignInfo);
         Gateway.register(28780,receivePKWheelRankInfo);
         Gateway.register(28782,receivePKWheelRewardInfo);
         Gateway.register(28784,receivePKWheelGroupMatchInfo);
         Gateway.register(28786,receivePKWheelGroupRankInfo);
         Gateway.register(28787,receivePKWheelResult);
         Gateway.register(28790,receivePKWheelNormalRewardInfo);
         Gateway.register(28792,receivePKWheelFinalRankInfo);
         Gateway.register(28800,receivePKWheelGuessInfo);
         Gateway.register(28802,receivePKModeBanSoulInfo);
         Gateway.register(28804,receivePKModeSoulVote);
         Gateway.register(28806,receiveEnterPKSpectate);
         Gateway.register(28834,receiveRecordRankInfo);
      }
      
      public static function receiveRecordRankInfo(param1:ByteArray) : void
      {
         var _loc12_:Object = null;
         var _loc3_:int = 0;
         var _loc13_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:Object = null;
         var _loc11_:Array = null;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc7_:Array = [];
         var _loc9_:int = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc9_)
         {
            _loc12_ = {};
            _loc13_ = param1.readInt();
            _loc10_ = param1.readInt();
            _loc11_ = [];
            _loc4_ = 0;
            while(_loc4_ < _loc10_)
            {
               _loc2_ = {};
               _loc2_.rank = param1.readInt();
               _loc2_.id = param1.readInt();
               _loc2_.name = param1.readUTF();
               _loc2_.kill = param1.readInt();
               _loc2_.sex = param1.readByte();
               _loc8_ = param1.readInt();
               _loc6_ = [];
               _loc5_ = 0;
               while(_loc5_ < _loc8_)
               {
                  _loc6_[_loc5_] = [param1.readInt(),param1.readInt()];
                  _loc5_++;
               }
               _loc2_.soulList = _loc6_;
               if(_loc3_ == 0)
               {
                  _loc11_.push(_loc2_);
               }
               else
               {
                  switch(_loc2_.rank)
                  {
                     case 1:
                        _loc11_[1] = _loc2_;
                        break;
                     case 2:
                        _loc11_[0] = _loc2_;
                        break;
                     case 3:
                        _loc11_[2] = _loc2_;
                  }
               }
               _loc4_++;
            }
            _loc12_.time = _loc13_;
            _loc12_.playerList = _loc11_;
            _loc7_.push(_loc12_);
            _loc3_++;
         }
         PKRaceControl.getInstance().refreshRecordRank(_loc7_);
      }
      
      public static function receivePKWheelInfo(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = param1.readInt();
            PKRaceControl.getInstance().soulTeam[_loc5_] = _loc6_;
            _loc5_++;
         }
         PKRaceControl.getInstance().winRate = param1.readInt();
         PKRaceControl.getInstance().dropCount = param1.readInt();
         PKRaceControl.getInstance().cdTime = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         PKRaceControl.getInstance().totalCount = _loc2_ + _loc4_;
         PKRaceControl.getInstance().updatePanelData();
      }
      
      public static function receiveUpdateWheelInfo(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:String = _loc2_.toString();
         if("0" !== _loc3_)
         {
            PromptControl.getInstance().autoDestroyText("调整阵容失败");
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("调整阵容成功");
            PKRaceControl.getInstance().saveSoulTeam(true);
         }
      }
      
      public static function receivePKWheelBox(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc2_.push(param1.readInt());
         _loc2_.push(param1.readInt());
         _loc2_.push(param1.readInt());
         _loc2_.push(param1.readInt());
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_] == GameData.me.id)
            {
               PKRaceControl.getInstance().setWheelBox(_loc2_[_loc3_ + 1]);
            }
            _loc3_++;
         }
      }
      
      public static function receivePKWheelBanSoulInfo(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         _loc3_ = 0;
         PKRaceControl.getInstance().clearVoteSoulInfo();
         var _loc2_:int = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            PKRaceControl.getInstance().updateBanSoulList(param1.readInt(),param1.readInt());
            _loc3_++;
         }
         PKRaceControl.getInstance().sortBanSoulList();
         _loc2_ = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            PKRaceControl.getInstance().updateMyVoteList(param1.readInt());
            _loc3_++;
         }
         _loc2_ = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            PKRaceControl.getInstance().updateVoteSoulList(param1.readInt(),param1.readInt());
            _loc3_++;
         }
         PKRaceControl.getInstance().updateBanSoulData();
      }
      
      public static function receivePKWheelSoulVote(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:String = _loc2_.toString();
         if("0" !== _loc3_)
         {
            PromptControl.getInstance().autoDestroyText("投票失败");
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("投票成功");
            PKRaceControl.getInstance().getBanSoulInfo();
         }
      }
      
      public static function receivePKModeBanSoulInfo(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         _loc3_ = 0;
         PKRaceControl.getInstance().clearPKModeVoteSoulInfo();
         var _loc2_:int = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            PKRaceControl.getInstance().pkBanSoulList.push([param1.readInt(),param1.readInt()]);
            _loc3_++;
         }
         _loc2_ = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            PKRaceControl.getInstance().pkMyVoteList.push(param1.readInt());
            _loc3_++;
         }
         _loc2_ = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            PKRaceControl.getInstance().pkVoteSoulList.push([param1.readInt(),param1.readInt()]);
            _loc3_++;
         }
         PKRaceControl.getInstance().updateBanSoulData();
      }
      
      public static function receivePKModeSoulVote(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_.toString())
         {
            case "0":
               PromptControl.getInstance().autoDestroyText("投票成功");
               PKRaceControl.getInstance().getBanSoulInfo();
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("投票武魂错误");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("武魂不在投票榜上");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("已经参加过投票了");
               break;
            case "-4":
               PromptControl.getInstance().autoDestroyText("还没有报名");
               break;
            case "-5":
               PromptControl.getInstance().autoDestroyText("报名阶段才可以投票");
               break;
            case "-6":
               PromptControl.getInstance().autoDestroyText("上个赛季打过比武才能投票");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("投票失败");
         }
      }
      
      public static function receivePKWheelRaceBaseInfo(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         PKRaceControl.getInstance().currStage = param1.readInt();
         var _loc6_:int = param1.readInt();
         PKRaceControl.getInstance().sign = _loc6_ == 1;
         PKRaceControl.getInstance().score = param1.readInt();
         PKRaceControl.getInstance().myRank = param1.readInt();
         PKRaceControl.getInstance().curMode = param1.readInt();
         PKRaceControl.getInstance().nextMode = param1.readInt();
         var _loc3_:int = param1.readInt();
         PKRaceControl.getInstance().rankRewardList = [];
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc7_ = param1.readInt();
            PKRaceControl.getInstance().rankRewardList[_loc4_] = [_loc7_,_loc2_];
            _loc5_++;
         }
         PKRaceControl.getInstance().updateRacePanelData();
      }
      
      public static function receivePKWheelSignInfo(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_.toString())
         {
            case "0":
               Send.sendGetWheelBaseInfo();
               PromptControl.getInstance().autoDestroyText("报名成功，记得准时参加哦");
               PKRaceControl.getInstance().closePKRacePanel();
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("你已报名");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("报名失败");
         }
      }
      
      public static function receivePKWheelRankInfo(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc12_:int = 0;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc13_:int = 0;
         var _loc10_:int = 0;
         var _loc3_:String = null;
         var _loc14_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc15_:int = param1.readInt();
         var _loc11_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc11_)
         {
            _loc12_ = param1.readInt();
            _loc6_ = param1.readUTF();
            _loc7_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc13_ = param1.readInt();
            _loc10_ = param1.readInt();
            _loc3_ = "";
            _loc14_ = param1.readInt();
            _loc5_ = 0;
            while(_loc5_ < _loc14_)
            {
               _loc8_ = param1.readInt();
               _loc2_ = param1.readInt();
               _loc3_ = _loc3_ + _loc8_ + ":" + _loc2_;
               if(_loc5_ < _loc14_ - 1)
               {
                  _loc3_ += ",";
               }
               _loc5_++;
            }
            switch(_loc15_ - 2)
            {
               case 0:
                  PKRaceControl.getInstance().scoreRankList[_loc4_] = [_loc12_,_loc6_,_loc7_,_loc10_,_loc3_];
                  break;
               case 1:
            }
            _loc4_++;
         }
         PKRaceControl.getInstance().updateRankData();
      }
      
      public static function receivePKWheelRewardInfo(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:String = _loc2_.toString();
         if("0" !== _loc3_)
         {
            PromptControl.getInstance().autoDestroyText("领取奖励失败");
         }
         else
         {
            Send.sendGetWheelBaseInfo();
            PromptControl.getInstance().autoDestroyText("领取奖励成功");
         }
      }
      
      public static function receivePKWheelGroupMatchInfo(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc14_:int = 0;
         var _loc9_:String = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         _loc5_ = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         _loc14_ = 0;
         _loc9_ = null;
         _loc4_ = 0;
         var _loc11_:int = 0;
         var _loc3_:int = 0;
         var _loc16_:int = 0;
         var _loc12_:int = 0;
         var _loc10_:int = 0;
         _loc5_ = 0;
         _loc14_ = 0;
         _loc9_ = null;
         _loc4_ = 0;
         _loc11_ = 0;
         _loc3_ = 0;
         _loc16_ = 0;
         _loc12_ = 0;
         _loc10_ = 0;
         var _loc15_:int = param1.readInt();
         var _loc13_:int = param1.readInt();
         switch(_loc15_ - 3)
         {
            case 0:
               PKRaceControl.getInstance().groupMatchList = [];
               _loc5_ = 0;
               while(_loc5_ < _loc13_)
               {
                  _loc14_ = param1.readInt();
                  _loc9_ = param1.readUTF();
                  _loc2_ = param1.readInt();
                  _loc4_ = param1.readInt();
                  _loc6_ = param1.readInt();
                  PKRaceControl.getInstance().groupMatchList.push([_loc14_,_loc9_,_loc2_,_loc4_,_loc6_]);
                  _loc5_++;
               }
               break;
            case 1:
               PKRaceControl.getInstance().eliminateList = [];
               _loc5_ = 0;
               while(_loc5_ < _loc13_)
               {
                  _loc8_ = param1.readInt();
                  PKRaceControl.getInstance().eliminateList[_loc5_] = [];
                  _loc7_ = 0;
                  while(_loc7_ < _loc8_)
                  {
                     _loc14_ = param1.readInt();
                     _loc9_ = param1.readUTF();
                     _loc4_ = param1.readInt();
                     _loc11_ = param1.readInt();
                     _loc3_ = param1.readInt();
                     _loc16_ = param1.readInt();
                     _loc12_ = param1.readInt();
                     _loc10_ = param1.readInt();
                     PKRaceControl.getInstance().eliminateList[_loc5_].push([_loc14_,_loc9_,_loc4_,_loc11_,_loc3_,_loc16_,_loc12_,_loc10_]);
                     _loc7_++;
                  }
                  _loc5_++;
               }
               break;
            case 2:
               PKRaceControl.getInstance().finalList = [];
               _loc5_ = 0;
               while(_loc5_ < _loc13_)
               {
                  _loc14_ = param1.readInt();
                  _loc9_ = param1.readUTF();
                  _loc4_ = param1.readInt();
                  _loc11_ = param1.readInt();
                  _loc3_ = param1.readInt();
                  _loc16_ = param1.readInt();
                  _loc12_ = param1.readInt();
                  _loc10_ = param1.readInt();
                  PKRaceControl.getInstance().finalList.push([_loc14_,_loc9_,_loc4_,_loc11_,_loc3_,_loc16_,_loc12_,_loc10_]);
                  _loc5_++;
               }
         }
         PKRaceControl.getInstance().updateRaceData();
      }
      
      public static function receivePKWheelGroupRankInfo(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         PKRaceControl.getInstance().groupRankList = [];
         var _loc3_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc4_ = param1.readInt();
            PKRaceControl.getInstance().groupRankList[_loc6_] = [];
            _loc7_ = 0;
            while(_loc7_ < _loc4_)
            {
               _loc5_ = param1.readInt();
               _loc8_ = param1.readUTF();
               _loc9_ = param1.readInt();
               _loc2_ = param1.readInt();
               PKRaceControl.getInstance().groupRankList[_loc6_].push([_loc5_,_loc8_,_loc9_,_loc2_]);
               _loc7_++;
            }
            _loc6_++;
         }
         PKRaceControl.getInstance().updateGroupRankData();
      }
      
      public static function receivePKWheelResult(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("你放弃了比赛，胜利果实轻易被对手拿走了");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("对手没有如期参加比赛，你获得本轮比赛的胜利果实");
         }
         Send.sendGetWheelGroupMatchInfo(PKRaceControl.getInstance().currStage);
      }
      
      public static function receivePKWheelNormalRewardInfo(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInt();
         PKRaceControl.getInstance().normalRewardStatusList = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            PKRaceControl.getInstance().normalRewardStatusList.push(param1.readInt());
            _loc3_++;
         }
         PKRaceControl.getInstance().updateNormalRewardStatus();
      }
      
      public static function receivePKWheelFinalRankInfo(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc12_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = param1.readInt();
         PKRaceControl.getInstance().finalRankList = [];
         _loc8_ = 0;
         while(_loc8_ < _loc5_)
         {
            _loc6_ = param1.readInt();
            _loc10_ = param1.readUTF();
            _loc11_ = param1.readInt();
            _loc3_ = param1.readInt();
            _loc4_ = "";
            _loc7_ = param1.readInt();
            _loc9_ = 0;
            while(_loc9_ < _loc7_)
            {
               _loc12_ = param1.readInt();
               _loc2_ = param1.readInt();
               _loc4_ = _loc4_ + _loc12_ + ":" + _loc2_;
               if(_loc9_ < _loc7_ - 1)
               {
                  _loc4_ += ",";
               }
               _loc9_++;
            }
            PKRaceControl.getInstance().finalRankList.push([_loc6_,_loc10_,_loc11_,_loc3_,_loc4_]);
            _loc8_++;
         }
         PKRaceControl.getInstance().updateRankData();
      }
      
      public static function receivePKWheelGuessInfo(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("点赞成功，感谢你支持");
               Send.sendGetWheelGroupMatchInfo(PKRaceControl.getInstance().currStage);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已经点赞过了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("当前还没有点赞比赛名单");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("点赞时间已过");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("点赞失败" + _loc2_);
         }
      }
      
      public static function receiveEnterPKSpectate(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_.toString())
         {
            case "0":
               PromptControl.getInstance().autoDestroyText("正在进入观战");
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("房间观战人数已满");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("战斗还未开始");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("战斗已结束");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("进入观战失败" + _loc2_);
         }
      }
   }
}

