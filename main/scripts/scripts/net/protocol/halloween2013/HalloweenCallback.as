package net.protocol.halloween2013
{
   import cookie.CacheData;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.halloween2013.HalloweenModule;
   import func.kingdom.KingdomModule;
   import func.kingdom.other.OtherKingdomModule;
   import func.pumpkinCity.PumpkinCityModule;
   import func.sports.SportsScoreControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class HalloweenCallback
   {
      
      public function HalloweenCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8692,receiveTrickData);
         Gateway.register(8701,receiveScareResult);
         Gateway.register(8694,receiveChangeAdv);
         Gateway.register(8700,receiveRewardRet);
         Gateway.register(8698,receiveDontCry);
         Gateway.register(8696,receiveScare);
         Gateway.register(8684,receivePumpkinCityData);
         Gateway.register(8686,receiveVoteRet);
         Gateway.register(8688,receiveExchangeRes);
         Gateway.register(8690,receiveDaqiaoReward);
         Gateway.register(30279,receiveGetScoreRecord);
      }
      
      private static function receiveExchangeRes(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int;
         switch(_loc4_ = int(ByteArrayUtilsForRead.readShort(param1)))
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("兑换成功");
               if(_loc3_ == 1)
               {
                  if(PumpkinCityModule.getInstance().checkShow(160761))
                  {
                     NewStoryModule.getInstance().startStory(160761);
                     CacheData.getInstance().setCacheNewStory("NEWSTORYARRAY",160761);
                  }
               }
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "exchangeId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"HallowmasExchange");
               break;
            case 2:
            case 105:
               PromptControl.getInstance().autoDestroyText("兑换错误");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            case 106:
               PromptControl.getInstance().autoDestroyText("兑换不存在");
               break;
            case 107:
               PromptControl.getInstance().autoDestroyText("您兑换的物品已达到兑换上限");
               break;
            case 108:
               PromptControl.getInstance().autoDestroyText("战鬼徽章不足");
         }
      }
      
      private static function receiveDaqiaoReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc4_:int;
         switch(_loc4_ = int(ByteArrayUtilsForRead.readShort(param1)))
         {
            case 113:
               PromptControl.getInstance().autoDestroyText("该奖励已领");
               break;
            case 114:
               PromptControl.getInstance().autoDestroyText("你献的花还不够");
               break;
            case 102:
               PromptControl.getInstance().autoDestroyText("奖励已领");
               break;
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "exchangeId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"HallowmasReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("领取失败");
               PromptControl.getInstance().debugText("物品不存在");
               break;
            case 115:
               PromptControl.getInstance().autoDestroyText("之前的奖励还没领");
               break;
            case 116:
               PromptControl.getInstance().autoDestroyText(" 已经领取过了");
         }
      }
      
      private static function receiveVoteRet(param1:ByteArray) : void
      {
         var _loc6_:String = null;
         var _loc2_:Array = null;
         var _loc5_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         if(_loc5_ >= 100)
         {
            switch(_loc5_ - 101)
            {
               case 0:
                  PromptControl.getInstance().debugText("自己城池还没有收复");
                  break;
               case 1:
               case 2:
                  PromptControl.getInstance().debugText("没有献花机会了");
            }
         }
         else
         {
            if(_loc3_ == 1)
            {
               _loc6_ = "花鬘";
            }
            else if(_loc3_ == 2)
            {
               _loc6_ = "董卓";
            }
            else
            {
               _loc6_ = "颜良";
            }
            PumpkinCityModule.getInstance().voteSuccess(_loc5_);
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "uid":GameData.me.id,
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "soulId":_loc6_,
               "rewardNum":_loc4_
            });
            ReportLogUtils.send(_loc2_,"HallowmasVote");
         }
      }
      
      private static function receivePumpkinCityData(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:Array = ByteArrayUtils.readArrayInfo(param1,2,1);
         var _loc6_:Array = ByteArrayUtils.readArrayInfoEx(param1,1,1,2);
         var _loc7_:Array = ByteArrayUtils.readArrayInfoEx(param1,1,1,3);
         PumpkinCityModule.getInstance().receivePumpkinCityData(_loc3_,_loc9_,_loc4_,_loc8_,_loc5_,_loc2_,_loc6_,_loc7_);
      }
      
      private static function onExploitChange(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         SportsScoreControl.getInstance().showScore(_loc2_);
      }
      
      private static function receiveScareResult(param1:ByteArray) : void
      {
         var _loc2_:Boolean = ByteArrayUtilsForRead.readInt(param1) == 3;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc3_ - 1)
         {
            case 0:
               _loc3_ = 100;
               break;
            case 1:
               _loc3_ = 50;
               break;
            case 2:
               _loc3_ = 20;
         }
         HalloweenModule.getInstance().receiveScareResult(_loc2_,_loc3_);
      }
      
      private static function receiveScare(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 101:
               PromptControl.getInstance().autoDestroyText("自己未收复城池");
               break;
            case 103:
               PromptControl.getInstance().autoDestroyText("没有夜鬼时装");
               break;
            case 104:
            case 201:
               PromptControl.getInstance().autoDestroyText("今天已经惊吓过了");
               break;
            case 112:
               PromptControl.getInstance().autoDestroyText("背包至少一个空格");
               break;
            case 113:
               PromptControl.getInstance().autoDestroyText("资源不够");
         }
      }
      
      private static function receiveDontCry(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 106:
               PromptControl.getInstance().autoDestroyText("没有安神糖果");
               break;
            case 107:
               PromptControl.getInstance().autoDestroyText("爱心满");
               break;
            case 108:
               PromptControl.getInstance().autoDestroyText("爱心已达累计上限");
               break;
            case 202:
               PromptControl.getInstance().autoDestroyText("惊恐值为0");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("安抚成功");
         }
      }
      
      private static function receiveRewardRet(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 109:
               PromptControl.getInstance().autoDestroyText("没这兑换");
               break;
            case 110:
               PromptControl.getInstance().autoDestroyText("已经兑换过了");
               break;
            case 111:
               PromptControl.getInstance().autoDestroyText("爱心数不够");
               break;
            case 112:
               PromptControl.getInstance().autoDestroyText("背包至少一个空格");
               break;
            case 110:
               PromptControl.getInstance().autoDestroyText("已经领取背景卡了");
               break;
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
         }
      }
      
      private static function receiveChangeAdv(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
      }
      
      private static function receiveTrickData(param1:ByteArray) : void
      {
         var _loc9_:int = 0;
         var _loc13_:int = 0;
         var _loc10_:int = 0;
         var _loc3_:int = 0;
         var _loc16_:int = 0;
         var _loc12_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc14_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:Boolean = ByteArrayUtilsForRead.readInt(param1) == 1;
         var _loc11_:Vector.<int> = new Vector.<int>();
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         _loc9_ = 0;
         while(_loc9_ < _loc2_)
         {
            _loc13_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc10_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            if(_loc10_ == 1)
            {
               _loc11_.push(_loc13_);
            }
            _loc9_++;
         }
         if(_loc8_)
         {
            _loc11_.push(5);
         }
         var _loc15_:Vector.<int> = new Vector.<int>();
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         _loc9_ = 0;
         while(_loc9_ < _loc4_)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc16_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc15_.push(_loc3_);
            _loc9_++;
         }
         HalloweenModule.getInstance().receiveTroubleData(_loc12_,_loc5_,_loc6_,_loc7_,_loc8_,_loc11_,_loc15_,_loc14_);
         KingdomModule.getInstance().updateFriendPanel();
         OtherKingdomModule.getInstance().updateFriendPanel();
      }
      
      private static function receiveGetScoreRecord(param1:ByteArray) : void
      {
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "uid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "addType":(param1.readInt() == 1 ? "副本" : "弱肉强食"),
            "passId":param1.readInt(),
            "Score":param1.readInt(),
            "itemId":param1.readInt(),
            "count":param1.readInt(),
            "time":CommonUtils.getTimeDesc()
         });
         ReportLogUtils.send(_loc2_,"FubenReward");
      }
   }
}

