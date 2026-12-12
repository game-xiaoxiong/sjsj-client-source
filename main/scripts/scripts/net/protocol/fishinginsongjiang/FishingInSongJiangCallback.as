package net.protocol.fishinginsongjiang
{
   import cfg.Global;
   import data.GameData;
   import data.ServerList;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.fishinginsongjiang.FishingInSongJiangControll;
   import net.Gateway;
   import net.protocol.Msg;
   import newFunc.dessertIsland.DessertIslandControl;
   import newFunc.mentalMethod.MentalMethodControl;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class FishingInSongJiangCallback
   {
      
      private var m_suipianNum:int;
      
      public function FishingInSongJiangCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8709,onReceiverFinishingDataRet);
         Gateway.register(8711,onReceiverFinishingRet);
         Gateway.register(8713,onReceiverExchangeRet);
         Gateway.register(9145,onReceiverStoryReward);
         Gateway.register(9147,onReceiverMixYishi);
         Gateway.register(9149,onReceiverProgress);
         Gateway.register(9151,onReceiverHuangyueying);
         Gateway.register(Msg.ST_FOODIE_PASS_REWARD,onReceiverPassReward);
         Gateway.register(9153,onReceiverTimeFactoryData);
      }
      
      private static function onReceiverTimeFactoryData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = param1.readInt();
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_.push(param1.readInt());
            _loc4_++;
         }
         FishingInSongJiangControll.instance.updateTimeFactoryPanel(_loc2_);
      }
      
      private static function onReceiverFinishingDataRet(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc14_:Array = null;
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc8_)
         {
            _loc14_ = [];
            _loc14_.push(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc14_.push(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc7_.push(_loc14_);
            _loc4_++;
         }
         var _loc13_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc11_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc12_:int = int(ByteArrayUtilsForRead.readInt(param1));
         FishingInSongJiangControll.instance.iFishingNum = _loc5_;
         FishingInSongJiangControll.instance.arrExchangeTime = _loc7_;
         FishingInSongJiangControll.instance.arrExchangeInfo = _loc13_;
         m_suipianNum = _loc10_;
         FishingInSongJiangControll.instance.getConch(_loc9_,_loc6_);
         FishingInSongJiangControll.instance.getFrozenGround(_loc10_,_loc3_,_loc2_,_loc11_,_loc12_);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("updateActivityNum"));
      }
      
      private static function onReceiverFinishingRet(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "uid":GameData.me.id,
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "type":_loc3_
         });
         ReportLogUtils.send(_loc2_,"FoodTemptationChange");
         switch(_loc4_)
         {
            case 0:
               FishingInSongJiangControll.instance.showFishingRet();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("要有一个空余格子");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("超过每日最大次数");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("类型错误");
         }
      }
      
      private static function onReceiverExchangeRet(param1:ByteArray) : void
      {
         var _loc7_:String = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc2_:Array = null;
         var _loc6_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc6_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("兑换成功");
               _loc7_ = FishingInSongJiangControll.instance.getInfoByKeyAndIndex("RewardList",_loc5_);
               _loc3_ = FishingInSongJiangControll.instance.getInfoByKeyAndIndex("Item2Del",_loc5_);
               _loc4_ = _loc3_.split(/;/);
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Id":_loc5_,
                  "exchangeid":_loc7_,
                  "costId":_loc4_[0] + "|" + _loc4_[1]
               });
               ReportLogUtils.send(_loc2_,"FoodTemptationChange");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有这个兑换物品哦");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("你已经兑换过该物品不能再兑换了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("请收集足够的材料后再来兑换");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function receiveGetScoreRecord(param1:ByteArray) : void
      {
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "uid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "addType":(param1.readInt() == 1 ? "副本" : "钓鱼"),
            "passId":param1.readInt(),
            "Score":param1.readInt(),
            "itemId":param1.readInt(),
            "count":param1.readInt(),
            "time":CommonUtils.getTimeDesc()
         });
         ReportLogUtils.send(_loc2_,"FishGetRecord");
      }
      
      private static function onReceiverStoryReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               FishingInSongJiangControll.instance.m_storyReward = 1;
               DessertIslandControl.getInstance().removeRandomReward();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function onReceiverMixYishi(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         DessertIslandControl.getInstance().updateMiaoPage1();
         DessertIslandControl.getInstance().updateMiaoPage2();
         MentalMethodControl.getInstance().openComposeYishiPanel(m_suipianNum);
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("合成成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function onReceiverProgress(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         FishingInSongJiangControll.instance.m_allYishiProgress = _loc2_;
         DessertIslandControl.getInstance().updateMiaoPage1();
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("解锁成功！");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function onReceiverHuangyueying(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               DessertIslandControl.getInstance().updateMiaoButton();
               DessertIslandControl.getInstance().oPenShiGuang();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("未完成");
         }
      }
      
      private static function onReceiverPassReward(param1:ByteArray) : void
      {
      }
   }
}

