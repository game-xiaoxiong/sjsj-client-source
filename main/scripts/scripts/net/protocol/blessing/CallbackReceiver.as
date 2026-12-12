package net.protocol.blessing
{
   import control.HintTextControl;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.anniversary2.Anniversary2Controller;
   import func.blessingWall.BlessingWallControl;
   import net.Gateway;
   import ui.newGuide.NewGuideControl;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(2319,onReceiveChatBroadCast);
         Gateway.register(8576,onReceiveBlessingRecord);
         Gateway.register(8568,receiveBlessingResult);
         Gateway.register(8562,receiveAnniversaryData);
         Gateway.register(8570,receiveBlessingRewardResult);
      }
      
      private static function onReceiveBlessingRecord(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            onReceiveChatBroadCast(param1);
            _loc3_++;
         }
      }
      
      private static function onReceiveChatBroadCast(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         BlessingWallControl.getInstance().addBlessingWord(_loc4_,_loc2_);
      }
      
      private static function receiveBlessingResult(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         BlessingWallControl.getInstance().receiveCommitResult(_loc2_);
      }
      
      public static function receiveAnniversaryData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc2_)
         {
            _loc4_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc9_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            _loc8_[_loc4_] = _loc9_;
            _loc7_++;
         }
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         BlessingWallControl.getInstance().receiveBlessingData(_loc8_,_loc6_,_loc5_);
         if(_loc3_ && !NewGuideControl.getInstance().isInGuide())
         {
            Anniversary2Controller.instance.openPanel();
         }
      }
      
      private static function receiveBlessingRewardResult(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Id":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveBlessingReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励次数不对");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("不合法次数");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("奖励已领取");
               break;
            case 4:
               HintTextControl.getInstance().showBagFullMsg();
         }
      }
   }
}

