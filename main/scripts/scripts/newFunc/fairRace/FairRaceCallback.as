package newFunc.fairRace
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import flash.utils.ByteArray;
   import net.Gateway;
   import newFunc.mentalMethod.MentalMethodControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   
   public final class FairRaceCallback
   {
      
      private static const PACKAGE_STR:String = "protocol.beastRace.CallbackReceiver";
      
      public function FairRaceCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(28823,receiveFairRaceInfo);
         Gateway.register(28830,receiveFairRewardBox);
         Gateway.register(28829,receiveFairRaceRewardInfo);
         Gateway.register(28935,receiveFairRaceReward);
         Gateway.register(28933,receiveFairRaceExchangeShop);
         Gateway.register(28825,receiveFairRaceSoulSkill);
         Gateway.register(28827,receiveFairRaceRankInfo);
         Gateway.register(28831,receiveFairRaceSoulOrbmentSkill);
         Gateway.register(28937,receiveFairRaceSoulList);
      }
      
      public static function receiveFairRaceSoulOrbmentSkill(param1:ByteArray) : void
      {
         FairRaceControl.getInstance().leftRoleId = param1.readInt();
         FairRaceControl.getInstance().leftOrbmentSkillId = param1.readInt();
         FairRaceControl.getInstance().rightRoleId = param1.readInt();
         FairRaceControl.getInstance().rightOrbmentSkillId = param1.readInt();
      }
      
      public static function receiveFairRaceInfo(param1:ByteArray) : void
      {
         FairRaceControl.getInstance().winRate = param1.readInt();
         GameData.me.fairWinRate = FairRaceControl.getInstance().winRate;
         FairRaceControl.getInstance().totalCount = param1.readInt();
         FairRaceControl.getInstance().dropCount = param1.readInt();
         FairRaceControl.getInstance().cdTime = param1.readInt();
         FairRaceControl.getInstance().score = param1.readInt();
         FairRaceControl.getInstance().updatePanel();
      }
      
      public static function receiveFairRewardBox(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = param1.readInt();
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.readInt();
            FairRaceControl.getInstance().setRewardBox(_loc2_);
            _loc4_++;
         }
      }
      
      public static function receiveFairRaceRewardInfo(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         _loc8_ = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         FairRaceControl.getInstance().taskList = [];
         _loc8_ = 0;
         while(_loc8_ < _loc4_)
         {
            FairRaceControl.getInstance().taskList.push([param1.readInt(),param1.readInt(),param1.readInt()]);
            _loc8_++;
         }
         var _loc2_:Array = FairRaceControl.getInstance().taskList;
         FairRaceControl.getInstance().shopIsUpper = [];
         FairRaceControl.getInstance().shopList = [];
         var _loc5_:int = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < _loc5_)
         {
            _loc9_ = param1.readInt();
            _loc6_ = param1.readInt();
            FairRaceControl.getInstance().shopIsUpper.push(_loc9_);
            FairRaceControl.getInstance().shopList[_loc9_] = _loc6_;
            _loc8_++;
         }
         var _loc11_:Array = FairRaceControl.getInstance().shopList;
         FairRaceControl.getInstance().round = _loc7_;
         FairRaceControl.getInstance().roundScore = _loc3_;
         FairRaceControl.getInstance().scoreExchange = _loc10_;
         FairRaceControl.getInstance().initExchangeCfg();
         FairRaceControl.getInstance().updateTaskPanel();
         FairRaceControl.getInstance().updateShopPanel();
      }
      
      public static function receiveFairRaceReward(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         FairRaceControl.getInstance().updateTaskPanel();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               FairRaceControl.getInstance().updateTaskPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领取该奖励");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有领奖次数了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      public static function receiveFairRaceExchangeShop(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         FairRaceControl.getInstance().updateShopPanel();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("兑换成功");
               MentalMethodControl.getInstance().closeExchangeFairRacePanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("物品不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有兑换次数了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("没有竞技积分了");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满了");
         }
      }
      
      public static function receiveFairRaceSoulSkill(param1:ByteArray) : void
      {
         var i:int;
         var _soulPosition1:int;
         var _soulPosition2:int;
         var _soulPosition3:int;
         var _needTips:int;
         var _leftDay:int;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var confirmRequest:*;
         var onCheckBoxCallBack:*;
         var confirmRequest1:*;
         var onCheckBoxCallBack1:*;
         var ba:ByteArray = param1;
         var _count:int = ba.readInt();
         FairRaceControl.getInstance().soulSkillList = [];
         i = 0;
         while(i < _count)
         {
            FairRaceControl.getInstance().soulSkillList.push(ba.readInt());
            i = i + 1;
         }
         _soulPosition1 = ba.readShort();
         _soulPosition2 = ba.readShort();
         _soulPosition3 = ba.readShort();
         FairRaceControl.getInstance().soulTeam[0] = _soulPosition1;
         FairRaceControl.getInstance().soulTeam[1] = _soulPosition2;
         FairRaceControl.getInstance().soulTeam[2] = _soulPosition3;
         _needTips = ba.readShort();
         _leftDay = ba.readShort();
         FairRaceControl.getInstance().needTips = _needTips;
         FairRaceControl.getInstance().leftDay = _leftDay;
         if(_needTips)
         {
            confirmRequest = function():void
            {
            };
            onCheckBoxCallBack = function(param1:Boolean):void
            {
               FairRaceControl.getInstance().m_alert = param1;
            };
            if(!FairRaceControl.getInstance().m_alert)
            {
               _str = "全新公平竞技场开启啦！根据你之前剩余的兑换积分，做出了一定补偿发放，请尽快兑换噢~";
               _prompt = new PromptMsgCanCallBack(_str,"系统提示",4,confirmRequest);
               _prompt.checkLabel = "本次登录不再提示";
               _prompt.checkBoxCallBack = onCheckBoxCallBack;
               PromptWindowControl.getInstance().prompt(_prompt);
            }
         }
         if(!_leftDay)
         {
            confirmRequest1 = function():void
            {
            };
            onCheckBoxCallBack1 = function(param1:Boolean):void
            {
               FairRaceSend.sendGetFairRaceSoulSkill(GameData.me.slotID,param1);
            };
            if(FairRaceControl.getInstance().checkWillEnd())
            {
               _str = "风猫小Tips：本赛季即将结束，新赛季积分将会清零，还未兑换的小武将请抓紧时间兑换~";
               _prompt = new PromptMsgCanCallBack(_str,"系统提示",4,confirmRequest1);
               _prompt.checkLabel = "本赛季不再提示";
               _prompt.checkBoxCallBack = onCheckBoxCallBack1;
               PromptWindowControl.getInstance().prompt(_prompt);
            }
         }
         FairRaceControl.getInstance().updateSoulSkill();
      }
      
      public static function receiveFairRaceRankInfo(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:String = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = param1.readInt();
         FairRaceControl.getInstance().rankList = [];
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc3_ = param1.readUTF();
            _loc6_ = param1.readInt();
            _loc8_ = param1.readInt();
            FairRaceControl.getInstance().rankList.push([_loc5_,_loc7_,_loc3_,_loc6_,_loc8_]);
            _loc4_++;
         }
         FairRaceControl.getInstance().updateRankData();
      }
      
      public static function receiveFairRaceSoulList(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("调整成功");
               FairRaceControl.getInstance().saveSoulTeam(true);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("重复位置");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("位置少于3个");
         }
      }
   }
}

