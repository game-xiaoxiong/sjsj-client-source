package net.protocol.vip
{
   import cfg.Global;
   import control.gp.GPControl;
   import data.GameData;
   import data.ServerList;
   import data.vip.VipEvent;
   import flash.utils.ByteArray;
   import func.rechargeQuestion.RechargeQuestionModule;
   import func.specialReward.SpecialRewardControl;
   import func.springSoulBack.SpringSoulBackModule;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.vip.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(6912,onVipInfo);
         Gateway.register(6925,onGetWeekReward);
         Gateway.register(6927,onGetDayReward);
         Gateway.register(6921,onBrooding);
         Gateway.register(6914,onVipBuy);
         Gateway.register(6915,onVipLvUp);
         Gateway.register(6923,onAddVipDay);
         Gateway.register(6916,onVipAboutStop);
         Gateway.register(6917,onVipStop);
         Gateway.register(6918,onVipReset);
         Gateway.register(6919,onVipPowerOver);
         Gateway.register(1578,onSurveyInfo);
         Gateway.register(8378,onSpringBackInfo);
         Gateway.register(8380,onSpringBackReward);
      }
      
      private static function onVipInfo(param1:ByteArray) : void
      {
         var _loc7_:int = param1.readByte();
         var _loc4_:int = param1.readByte();
         var _loc8_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc6_:int = param1.readByte();
         var _loc3_:int = param1.readByte();
         var _loc5_:int = param1.readByte();
         GPControl.getInstance().receiveGPInfo(_loc7_,_loc4_,_loc8_,_loc9_,_loc6_,_loc3_,_loc5_);
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "vip":_loc4_,
            "power":_loc8_,
            "YearCard":_loc6_,
            "weekReward":_loc3_,
            "dayReward":_loc5_,
            "vipStatus":_loc7_,
            "leftDay":GameData.me.vipDays
         });
         ReportLogUtils.send(_loc2_,"receiveVipInfo");
      }
      
      private static function onGetWeekReward(param1:ByteArray) : void
      {
         trace("收到服务器发来的领取每周奖励消息！");
         var _loc2_:int = param1.readByte();
         GPControl.getInstance().receiveWeekReward(_loc2_);
      }
      
      private static function onGetDayReward(param1:ByteArray) : void
      {
         trace("收到服务器发来的领取每日奖励消息！");
         var _loc2_:int = param1.readByte();
         GPControl.getInstance().receiveDayReward(_loc2_);
      }
      
      private static function onVipBuy(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         GPControl.getInstance().receiveBuyGPResult(_loc2_);
      }
      
      private static function onAddVipDay(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         GPControl.getInstance().receiveVipDays(_loc2_);
      }
      
      private static function onBrooding(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         if(GameData.me.vipBrooding == _loc2_)
         {
            Global.g_LocalEvents.dispatchEvent(new VipEvent("HasBrooding"));
         }
         else
         {
            GameData.me.vipBrooding = _loc2_;
            Global.g_LocalEvents.dispatchEvent(new VipEvent("BroodingUpdate"));
         }
      }
      
      private static function onVipLvUp(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readByte();
         var _loc2_:int = param1.readByte();
         GPControl.getInstance().receiveVipLevel(_loc2_);
      }
      
      private static function onVipAboutStop(param1:ByteArray) : void
      {
      }
      
      private static function onRenewOK() : void
      {
      }
      
      private static function onRenewCancel() : void
      {
      }
      
      private static function onVipStop(param1:ByteArray) : void
      {
         GPControl.getInstance().openGPTimeOverPanel(false);
      }
      
      private static function onVipReset(param1:ByteArray) : void
      {
         GPControl.getInstance().receiveGPReset();
      }
      
      private static function onVipPowerOver(param1:ByteArray) : void
      {
      }
      
      private static function onSurveyInfo(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         RechargeQuestionModule.getInstance().receiveSurveyInfo(_loc2_,_loc3_,_loc4_);
      }
      
      private static function onSpringBackInfo(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         _loc9_ = 0;
         var _loc8_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         SpringSoulBackModule.getInstance().receiveSpringInfo(_loc8_);
         var _loc10_:Array = [];
         var _loc4_:Array = [];
         var _loc2_:int = param1.readByte();
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc9_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc10_[_loc9_] = _loc7_;
            _loc5_++;
         }
         var _loc3_:int = param1.readByte();
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc9_ = param1.readInt();
            _loc4_.push(_loc9_);
            _loc6_++;
         }
         SpringSoulBackModule.getInstance().voteList = _loc10_;
         SpringSoulBackModule.getInstance().myVoteList = _loc4_;
         SpringSoulBackModule.getInstance().updatePanel();
         if(_loc4_.length == 0)
         {
            SpecialRewardControl.getInstance().updateCount(46,1);
         }
         else
         {
            SpecialRewardControl.getInstance().updateCount(46,0);
         }
      }
      
      private static function onSpringBackReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().debugText("还没投票呢");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
   }
}

