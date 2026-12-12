package net.protocol.mallActivity
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.mallActivity.MallActivityControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.mallActivity.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8656,receiveSaleFashionBuyResult);
      }
      
      private static function receiveSaleFashionBuyResult(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int;
         switch((_loc4_ = int(ByteArrayUtilsForRead.readShort(param1))).toString())
         {
            case "0":
               PromptControl.getInstance().autoDestroyText("购买成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "rewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"SaleFashionBuy");
               break;
            case "-1":
               PromptControl.getInstance().debugText("没有对应的购买选项");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("优惠券不足");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            case "-4":
               PromptControl.getInstance().debugText("你妹，什么叫做“购买失败”？");
         }
      }
      
      public static function receiveMallActivityCount(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         MallActivityControl.getInstance().receiveCount(_loc2_);
      }
      
      public static function receiveMallActivityGetRewardResult(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         MallActivityControl.getInstance().receiveRewardResult(_loc3_,_loc2_);
      }
      
      public static function receiveMallActivityInfo(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc6_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc5_ = param1.readInt();
            _loc6_[_loc5_] = true;
            _loc3_++;
         }
         MallActivityControl.getInstance().receiveStateInfo(_loc6_,_loc2_);
      }
      
      public static function receiveChargeInfo(param1:ByteArray) : void
      {
         var _loc2_:Array = ByteArrayUtils.readArrayInfo(param1);
      }
      
      public static function receiveChargeInfoChange(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
      }
   }
}

