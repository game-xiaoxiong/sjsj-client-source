package func.sportGameThird.protocal
{
   import control.player.RolePlayerControl;
   import control.prompt.IPromptMessage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import data.propData.ChatGoods;
   import data.propData.PropBaseData;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import func.MieMieYear.MieMieYearControl;
   import func.fashionRoom.FashionDataControl;
   import func.rewardBubble.RewardBubbleControl;
   import func.signIn.PromptMsgGetTorch;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportGamePassTittleConfigData;
   import func.sportGameThird.data.SportGamePassTittleConfigDataItem;
   import func.sportGameThird.data.SportNationData;
   import func.sportGameThird.data.SportScoreData;
   import func.sportGameThird.data.SportSubNationData;
   import func.sportGameThird.data.SportTorchData;
   import net.Gateway;
   import net.protocol.chat.Send;
   import newFunc.detectionTheft.DetectionTheftControl;
   import render.role.Player;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class SportCallback
   {
      
      private static const NATION_STR:Array = ["","魏","蜀","吴","群"];
      
      public function SportCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30226,receiveAttendInfo);
         Gateway.register(30228,receiveTorchInfo);
         Gateway.register(30222,receiveAttendRewardRet);
         Gateway.register(30224,receiveTorchRewardRet);
         Gateway.register(30225,receiveGetTorchRet);
         Gateway.register(30229,receiveNotifyGotTorch);
         Gateway.register(30231,receiveSelfScore);
         Gateway.register(5555,onRetST_ENTER_CHEST_PASS);
         Gateway.register(5557,receive_chest_pass_pick_ret);
         Gateway.register(5558,receive_notify_pick);
         Gateway.register(5559,receive_chest_pass_reward);
         Gateway.register(30238,receive_sports_nation_score);
         Gateway.register(8782,receiveCompensateData);
         Gateway.register(8784,receiveCompensateGet);
         Gateway.register(30267,receiveSoulStarData);
         Gateway.register(30269,receiveSoulStarVote);
         Gateway.register(5538,receiveSetCurrPassTitle);
         Gateway.register(30271,receiveGlobalNationTitle);
         Gateway.register(30273,receiveGlobalSportsTitle);
         Gateway.register(5567,receiveTitleOccupied);
         Gateway.register(30248,receiveRewardData);
         Gateway.register(30252,receiveNationRewardResult);
         Gateway.register(30275,receiveStepData);
         Gateway.register(9138,receiveGetCountryData);
         Gateway.register(30330,receiveAttendSelectCard);
         Gateway.register(30332,receiveBuy);
         Gateway.register(30334,receiveHeroRank);
      }
      
      private static function receiveGetCountryData(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         SportGameThirdControl.getInstance().updateCountryBuff(_loc3_,_loc4_);
      }
      
      private static function receiveRewardData(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         SportGameThirdControl.getInstance().dataNation.isNationRewarded = _loc2_;
         MieMieYearControl.getInstance().updatePanel(1,{"PARAM_UPDATE_INDEX":5});
      }
      
      private static function receiveNationRewardResult(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         SportGameThirdControl.getInstance()._clip = false;
         switch(_loc3_)
         {
            case 0:
               SportGameThirdControl.getInstance().rewardTage = true;
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "NationReward":1
               });
               ReportLogUtils.send(_loc2_,"receiveSport");
               SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":7});
               MieMieYearControl.getInstance().updatePanel(1,{"PARAM_UPDATE_INDEX":5});
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领过了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没加入国家");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("国家错误");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满了");
         }
      }
      
      private static function receive_get_sports_score(param1:ByteArray) : void
      {
         var _loc6_:String = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"_event_id"));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"_score2add"));
         switch(_loc3_)
         {
            case 0:
               _loc6_ = "恭喜!";
               break;
            case 41:
               _loc6_ = "烽火赤壁";
               break;
            case 21:
               _loc6_ = "天降宝箱";
               break;
            case 61:
               _loc6_ = "过关斩将";
               break;
            case 12:
               _loc6_ = "主公快跑 失败";
               break;
            case 11:
               _loc6_ = "主公快跑 胜利";
               break;
            case 31:
               _loc6_ = "争分夺秒\n剩余沙漏:" + _loc2_ / 2 + "个";
               break;
            case 71:
               _loc6_ = "兵贵神速";
               break;
            case 51:
               _loc6_ = "剑冢";
         }
         _loc6_ += "\n获得红包" + _loc2_;
         var _loc4_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc6_,"系统提示",3);
         _loc4_.yesLabel = "确认";
         var _loc5_:PropBaseData = GameData.g_propList.getProp(18182);
         _loc5_.curHeapNum = _loc2_;
         _loc4_.pustProp(_loc5_);
         PromptWindowControl.getInstance().prompt(_loc4_);
      }
      
      private static function receiveSoulStarData(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            SportGameThirdControl.getInstance().pushStarList(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc3_++;
         }
         SportGameThirdControl.getInstance().VoteCnt = ByteArrayUtilsForRead.readInt(param1);
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         SportGameThirdControl.getInstance().setSoulStarDate(_loc4_);
         SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":8});
      }
      
      private static function receiveSoulStarVote(param1:ByteArray) : void
      {
         var _loc4_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               SportGameThirdControl.getInstance().VoteCnt--;
               SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":8});
               _loc4_ = "投票成功";
               _loc3_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
               _loc3_.yesLabel = "确认";
               PromptWindowControl.getInstance().prompt(_loc3_);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("今日投票次数已用完");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("投票id错误");
         }
      }
      
      private static function receiveSetCurrPassTitle(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SetCurrPassTitle":1
               });
               ReportLogUtils.send(_loc2_,"receiveSport");
               SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":9});
               break;
            case 11:
               PromptControl.getInstance().autoDestroyText("积分不足");
               break;
            case 12:
               PromptControl.getInstance().autoDestroyText("你还没加入任何国家");
               break;
            case 13:
               PromptControl.getInstance().autoDestroyText("国家错误");
               break;
            case 14:
               PromptControl.getInstance().autoDestroyText("你已经领取最高级别称号,请不要重复领取,可在称号系统穿戴");
               break;
            case 15:
               PromptControl.getInstance().autoDestroyText("你的积分低于其他人的积分,领取失败");
         }
      }
      
      private static function readOtherPlayerData(param1:ByteArray) : PlayerData
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:PlayerData = new PlayerData();
         _loc2_.account = param1.readUTF();
         _loc2_.country = param1.readUnsignedShort();
         _loc2_.name = param1.readUTF();
         _loc2_.id = param1.readUnsignedInt();
         _loc2_.sportTotalScore = param1.readUnsignedInt();
         _loc2_.curPassTitle = param1.readInt();
         var _loc6_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            _loc3_ = int(param1.readUnsignedInt());
            _loc4_ = int(param1.readUnsignedInt());
            _loc2_.updateAttr(_loc3_,_loc4_);
            _loc5_++;
         }
         return _loc2_;
      }
      
      private static function receiveGlobalNationTitle(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:PlayerData = null;
         var _loc8_:int = int(param1.readUnsignedShort());
         _loc4_ = 0;
         while(_loc4_ < _loc8_)
         {
            _loc3_ = int(param1.readUnsignedShort());
            _loc6_ = int(param1.readUnsignedShort());
            _loc5_ = 0;
            while(_loc5_ < _loc6_)
            {
               _loc7_ = int(param1.readUnsignedShort());
               _loc2_ = readOtherPlayerData(param1);
               SportGamePassTittleConfigData.getInstance().setPlayerData(_loc3_,_loc7_,_loc2_);
               _loc5_++;
            }
            _loc4_++;
         }
         SportSend.getGlobalSportsTitle();
      }
      
      private static function receiveGlobalSportsTitle(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:PlayerData = null;
         var _loc6_:int = int(param1.readUnsignedInt());
         var _loc4_:int = int(param1.readUnsignedShort());
         SportGamePassTittleConfigData.getInstance().clearOtherPlayer();
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc5_ = int(param1.readUnsignedShort());
            _loc2_ = readOtherPlayerData(param1);
            SportGamePassTittleConfigData.getInstance().pushOtherPlayer(_loc2_);
            _loc3_++;
         }
         SportGamePassTittleConfigData.getInstance().m_iGetId = _loc6_;
         SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":9});
      }
      
      private static function receive_sports_nation_score(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc12_:SportSubNationData = null;
         var _loc20_:String = null;
         var _loc8_:int = 0;
         var _loc19_:int = 0;
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc15_:String = null;
         var _loc10_:int = 0;
         var _loc17_:int = 0;
         var _loc6_:int = 0;
         var _loc14_:int = 0;
         var _loc2_:SportNationData = SportGameThirdControl.getInstance().dataNation;
         var _loc13_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc2_.spyTodayScore = _loc13_;
         var _loc16_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc2_.spyTodayState = _loc16_;
         _loc7_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"count"));
         var _loc18_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            _loc19_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1,"nation_id"));
            _loc9_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"sports_score_nation"));
            _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"sports_score_nation_today"));
            _loc4_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"sports_rank_nation"));
            _loc12_ = new SportSubNationData();
            _loc12_.nationId = _loc19_;
            _loc12_.totalScore = _loc9_;
            _loc12_.todayScore = _loc5_;
            _loc12_.rank = _loc4_;
            _loc18_[_loc4_] = _loc12_;
            trace("国家分数" + _loc19_ + "国家分数" + _loc9_ + "国家分数" + _loc5_);
            _loc20_ = "国家分数" + _loc19_ + "国家分数" + _loc9_ + "国家分数" + _loc5_ + "|";
            _loc8_++;
         }
         _loc2_.firstStepNationVec = _loc18_;
         var _loc11_:Array = [];
         _loc7_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"count"));
         _loc10_ = 0;
         while(_loc10_ < _loc7_)
         {
            _loc17_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1,"rank"));
            _loc6_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1,"nation"));
            _loc14_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"score"));
            _loc12_ = new SportSubNationData();
            _loc12_.rank = _loc17_;
            _loc12_.nationId = _loc6_;
            _loc12_.totalScore = _loc14_;
            _loc11_[_loc17_] = _loc12_;
            trace("nation" + _loc6_ + "score" + _loc14_);
            _loc15_ = "rank" + _loc17_ + "nation" + _loc6_ + "score" + _loc14_ + "|";
            _loc10_++;
         }
         _loc2_.finalStepNationVec = _loc11_;
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "sportsNationScore":1,
            "spyToday":_loc13_,
            "finalStr":_loc15_,
            "firstStr":_loc20_
         });
         ReportLogUtils.send(_loc3_,"receiveSport");
         SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":5});
      }
      
      private static function receiveTitleOccupied(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedInt());
         var _loc3_:SportGamePassTittleConfigDataItem = SportGamePassTittleConfigData.getInstance().GetPassTittle(_loc2_);
         var _loc5_:String = "你的称号:" + _loc3_.Desc + "被人抢啦!快去抢回来吧!";
         var _loc4_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc5_,"系统提示",3);
         _loc4_.yesLabel = "确认";
         PromptWindowControl.getInstance().prompt(_loc4_);
      }
      
      private static function receive_chest_pass_reward(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc12_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc7_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1,"count"));
         var _loc10_:Vector.<PropBaseData> = new Vector.<PropBaseData>();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc12_ = int(ByteArrayUtilsForRead.readInt(param1,"info[1]"));
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1,"info[2]"));
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1,"info[3]"));
            _loc9_ = int(ByteArrayUtilsForRead.readInt(param1,"info[4]"));
            _loc11_ = int(ByteArrayUtilsForRead.readInt(param1,"info[5]"));
            _loc8_ = GameData.g_propList.getProp(_loc12_);
            _loc8_.curHeapNum = _loc3_;
            if(_loc2_)
            {
               if(_loc2_ == 20)
               {
                  _loc8_.beastAbility = 20;
                  _loc8_.quality = 6;
               }
               else
               {
                  _loc8_.quality = _loc2_;
               }
            }
            if(_loc8_.ItemKind2 == 211)
            {
               if(_loc9_ > 0)
               {
                  _loc8_.mentalMethodEntryList = [];
                  _loc8_.mentalMethodEntryList.push(_loc9_);
               }
               if(_loc11_ > 0)
               {
                  _loc8_.mentalMethodEntryList.push(_loc11_);
               }
            }
            else if(_loc8_.ItemKind1 == 24 && _loc9_ > 0)
            {
               _loc8_.treasureLevel = _loc9_;
            }
            _loc10_.push(_loc8_);
            _loc5_++;
         }
         var _loc13_:String = "恭喜获得以下奖励";
         var _loc6_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc13_,"系统提示",4);
         _loc6_.yesLabel = "确认";
         _loc7_ = 0;
         while(_loc7_ < _loc10_.length)
         {
            _loc6_.pustProp(_loc10_[_loc7_]);
            _loc7_++;
         }
         PromptWindowControl.getInstance().prompt(_loc6_);
      }
      
      private static function receive_notify_pick(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"player_id_"));
         var _loc4_:String = ByteArrayUtilsForRead.readUTF(param1,"account_");
         var _loc5_:String = ByteArrayUtilsForRead.readUTF(param1,"name_");
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"_drop_objid"));
      }
      
      private static function receive_chest_pass_pick_ret(param1:ByteArray) : void
      {
         var _loc3_:Player = null;
         var _loc5_:Point = null;
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"_ret"));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"_drop_objid"));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"_pick_type"));
         switch(_loc6_)
         {
            case 25:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            case 11:
               PromptControl.getInstance().autoDestroyText("掉落物已被拾取");
               break;
            case 12:
               PromptControl.getInstance().autoDestroyText("玩家不再掉落物旁边");
               break;
            case 13:
               PromptControl.getInstance().autoDestroyText("已经在拾取这个物品");
               break;
            case 26:
               PromptControl.getInstance().autoDestroyText("已达到最大拾取次数");
               break;
            case 0:
               if(_loc2_ == 1)
               {
                  PromptControl.getInstance().autoDestroyText("开始读条");
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("捡到啦~");
                  SportGameThirdControl.getInstance().rewardCount++;
                  _loc3_ = RolePlayerControl.getInstance().getPlayer(GameData.g_id) as Player;
                  _loc5_ = _loc3_.localToGlobal(new Point(0,0));
                  if(_loc3_)
                  {
                     RewardBubbleControl.getInstance().addBubble(30204,1,_loc5_);
                  }
               }
         }
      }
      
      private static function onRetST_ENTER_CHEST_PASS(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已在副本");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("未到开启时间！每日限时12:45-13:15, 18:45-19:15开启");
         }
      }
      
      private static function receiveSelfScore(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc19_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc2_:Array = null;
         _loc10_ = null;
         _loc2_ = null;
         SportGameThirdControl.getInstance().m_exchList = [];
         var _loc12_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc14_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc15_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc17_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc11_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc13_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc18_:int = int(ByteArrayUtilsForRead.readInt(param1));
         SportGameThirdControl.getInstance().m_myCoinNum = _loc15_;
         SportGameThirdControl.getInstance().m_SpyScore = _loc12_ - _loc14_;
         SportGameThirdControl.getInstance().m_Grade = _loc4_;
         SportGameThirdControl.getInstance().m_FinalGrade = _loc17_;
         SportGameThirdControl.getInstance().m_TodayGrade = _loc11_;
         SportGameThirdControl.getInstance().m_Other = _loc13_;
         SportGameThirdControl.getInstance().m_Rank = _loc18_;
         SportGameThirdControl.getInstance().m_myTotalScore = _loc12_;
         var _loc16_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc6_ = 0;
         while(_loc6_ < _loc16_)
         {
            _loc19_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
            SportGameThirdControl.getInstance().m_exchList.push([_loc19_,_loc9_]);
            _loc6_++;
         }
         var _loc7_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         SportGameThirdControl.getInstance().m_isBuyCard = _loc7_;
         SportGameThirdControl.getInstance().m_isGetFree = _loc5_;
         SportGameThirdControl.getInstance().m_limitCount = _loc3_;
         SportGameThirdControl.getInstance().m_leftDay = _loc8_;
         var _loc20_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc21_:String = ByteArrayUtilsForRead.readUTF(param1);
         SportSend.requestNationScore();
         SportSend.requestStep();
         SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":3});
         SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":3});
         SportGameThirdControl.getInstance().updateSeeOtherPanel();
         if(_loc20_ > 0)
         {
            if(_loc21_ != "wubi")
            {
               _loc10_ = "todayScore=" + _loc11_ + ",totalScore=" + _loc12_ + ",exchangedScore=" + _loc14_ + ",myCoinNum=" + _loc15_ + ",otherGgrade=" + _loc13_ + ",isBuyCard=" + _loc7_ + ",isGetFree=" + _loc5_ + ",limitCount=" + _loc3_ + ",leftDay=" + _loc8_ + ",addScore=" + _loc20_ + ",addScoreStr=" + _loc21_;
            }
            else
            {
               _loc10_ = "todayScore=" + _loc11_ + ",totalScore=" + _loc12_ + ",exchangedScore=" + _loc14_ + ",myCoinNum=" + _loc15_ + ",otherGgrade=" + _loc13_ + ",isBuyCard=" + _loc7_ + ",isGetFree=" + _loc5_ + ",limitCount=" + _loc3_ + ",leftDay=" + _loc8_ + ",addWubi=" + _loc20_;
            }
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "ScoreInfo":_loc10_
            });
            ReportLogUtils.send(_loc2_,"receiveSport");
            if(_loc12_ < _loc14_)
            {
               _loc10_ = "Diff=" + (_loc14_ - _loc12_) + ",totalScore=" + _loc12_ + ",exchangedScore=" + _loc14_;
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ScoreInfo":_loc10_
               });
               ReportLogUtils.send(_loc2_,"receiveSportError");
            }
         }
      }
      
      private static function receiveSelfScoreOld(param1:ByteArray) : void
      {
         var _loc14_:String = null;
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc11_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc13_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc12_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc3_:SportScoreData = SportGameThirdControl.getInstance().dataScore;
         _loc3_.todayScore = _loc7_;
         _loc3_.totalScore = _loc8_;
         _loc3_.exchangedScore = _loc10_;
         _loc3_.todayPosition = _loc5_;
         _loc3_.isSpy = _loc6_;
         _loc3_.spyScore = _loc11_;
         _loc3_.onSubmit = _loc2_;
         _loc14_ = "todayScore" + _loc7_ + ",totalScore" + _loc8_ + ",exchangedScore" + _loc10_ + ",todayPosition" + _loc5_ + ",isSpy" + _loc6_ + ",spyScore" + _loc11_ + ",onSubmit" + _loc2_ + ",gotReward" + _loc9_;
         SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":3});
         SportSend.requestNationScore();
         if(_loc9_)
         {
            DetectionTheftControl.getInstance().curPanelTip = 5;
            DetectionTheftControl.getInstance().opentipPanel();
         }
         var _loc4_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "SelfScore":1,
            "Desc":_loc14_,
            "origin":_loc12_,
            "addScore":_loc13_
         });
         ReportLogUtils.send(_loc4_,"receiveSport");
         SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":3});
      }
      
      private static function receiveNotifyGotTorch(param1:ByteArray) : void
      {
         var _loc3_:PropBaseData = FashionDataControl.getInstance().getPropByItemId(300785);
         if(_loc3_)
         {
            FashionDataControl.getInstance().changeStation(5,2,_loc3_.index,9);
         }
         var _loc2_:IPromptMessage = new PromptMsgGetTorch();
         _loc3_ = GameData.g_propList.getProp(300785);
         _loc2_.pustProp(_loc3_);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private static function receiveAttendInfo(param1:ByteArray) : void
      {
         var _loc8_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         SportGameThirdControl.getInstance().m_selectPos = _loc8_;
         SportGameThirdControl.getInstance().m_selectGuo = _loc7_;
         SportGameThirdControl.getInstance().m_pos1 = _loc3_;
         SportGameThirdControl.getInstance().m_pos2 = _loc5_;
         SportGameThirdControl.getInstance().m_pos3 = _loc4_;
         SportGameThirdControl.getInstance().m_pos4 = _loc6_;
         SportGameThirdControl.getInstance().m_isGet = _loc2_;
         if(_loc2_)
         {
            SportGameThirdControl.getInstance()._clip = false;
         }
         SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":1});
         SportGameThirdControl.getInstance().updatePanel(1);
      }
      
      private static function receiveAttendSelectCard(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc2_)
         {
            case 0:
               SportGameThirdControl.getInstance()._clip = true;
               SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":1});
               SportGameThirdControl.getInstance().updatePanel(1);
               PromptControl.getInstance().autoDestroyText("抽取成功");
               SportGameThirdControl.getInstance()._clip = false;
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "AttendInfo":1,
                  "nation":_loc4_
               });
               ReportLogUtils.send(_loc3_,"receiveSport");
               break;
            case 1:
               SportGameThirdControl.getInstance()._clip = false;
               PromptControl.getInstance().autoDestroyText("已经加入过国家了");
               break;
            case 2:
               SportGameThirdControl.getInstance()._clip = false;
               PromptControl.getInstance().autoDestroyText("加入国家失败");
         }
      }
      
      private static function receiveBuy(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "BuyReward":1,
                  "day":_loc4_,
                  "totalDay":_loc6_,
                  "type":_loc5_
               });
               ReportLogUtils.send(_loc3_,"receiveSport");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已经领取过了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未开通武运亨通卡");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("没有可领取的奖励 ");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满 ");
         }
      }
      
      private static function receiveHeroRank(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:Array = null;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         SportGameThirdControl.getInstance().m_heroList = [];
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _loc7_ = int(ByteArrayUtilsForRead.readShort(param1));
            _loc10_ = [];
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = 0;
            while(_loc6_ < _loc2_)
            {
               _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc8_ = ByteArrayUtilsForRead.readUTF(param1);
               _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc10_.push([_loc3_,_loc8_,_loc9_]);
               _loc6_++;
            }
            SportGameThirdControl.getInstance().m_heroList[_loc7_] = _loc10_;
            _loc5_++;
         }
         SportGameThirdControl.getInstance().updateHeroRankPanel();
      }
      
      private static function receiveGetTorchRet(param1:ByteArray) : void
      {
         var _loc3_:ChatGoods = null;
         var _loc4_:PropBaseData = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc3_ = new ChatGoods();
               _loc3_.putStr(1,GameData.me.name);
               Send.sendTextMsgItems(9,3601,_loc3_);
               _loc4_ = FashionDataControl.getInstance().getPropByItemId(300785);
               if(_loc4_)
               {
                  FashionDataControl.getInstance().changeStation(5,2,_loc4_.index,9);
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("你不是首发火炬手");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满,加入武运会失败");
         }
      }
      
      private static function receiveTorchInfo(param1:ByteArray) : void
      {
         var _loc2_:SportTorchData = SportGameThirdControl.getInstance().dataTorch;
         _loc2_.isFirst = ByteArrayUtilsForRead.readShort(param1) == 1;
         _loc2_.isHaveTorch = ByteArrayUtilsForRead.readShort(param1) == 1;
         _loc2_.translateCnt = ByteArrayUtilsForRead.readShort(param1);
         _loc2_.isReward = ByteArrayUtilsForRead.readShort(param1) == 1;
         SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":5});
      }
      
      private static function receiveTorchRewardRet(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("传递火炬的次数不够");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
      
      private static function receiveAttendRewardRet(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               SportGameThirdControl.getInstance()._clip = false;
               PromptControl.getInstance().autoDestroyText("成功领取");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "AttendReward":1
               });
               ReportLogUtils.send(_loc3_,"receiveSport");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("还未报名");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经领取过了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
      
      private static function receiveCompensateData(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         if(_loc2_ == 1)
         {
            SportGameThirdControl.getInstance().openPanel(7);
         }
      }
      
      private static function receiveCompensateGet(param1:ByteArray) : void
      {
         var _loc4_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ == 0)
         {
            _loc4_ = "选择成功";
            _loc3_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
            _loc3_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc3_);
         }
      }
      
      private static function receiveStepData(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         SportGameThirdControl.getInstance().nowStep = _loc2_;
         SportGameThirdControl.getInstance().nowRewardStep = _loc3_;
         SportGameThirdControl.getInstance().updatePanel(1);
         if(_loc2_ == 5)
         {
            TopButtonControl.getInstance().removeDynamicButton(54);
         }
         if(_loc2_ == 2)
         {
            SportSend.requestHeroRank(1);
         }
         else if(_loc2_ > 2)
         {
            SportSend.requestHeroRank(2);
         }
      }
   }
}

