package net.protocol.extendBag
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.extendBag.ExtendBagModule;
   import func.fashionRoom.extendFashionBag.ExtendFashionBagControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "net.protocol.extendBag.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1062,receiveExtendBagInfo);
         Gateway.register(1066,receiveExtendBagTimeRes);
         Gateway.register(1064,receiveExtendBagUpgradeRes);
      }
      
      public static function receiveExtendBagInfo(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = param1.readInt();
         var _loc10_:Array = [];
         var _loc11_:String = "";
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            _loc4_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            _loc5_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            _loc10_[_loc4_] = _loc5_;
            _loc11_ += _loc4_ + ";" + _loc5_ + "|";
            _loc7_++;
         }
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         if(_loc6_ == 1)
         {
            ExtendBagModule.getInstance().setBagInfo(_loc8_,_loc9_,_loc10_,_loc3_);
         }
         else
         {
            ExtendFashionBagControl.getInstance().setBagInfo(_loc8_,_loc9_,_loc10_,_loc3_);
         }
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "status":_loc8_,
            "time":_loc9_,
            "type":_loc6_,
            "str":_loc11_
         });
         ReportLogUtils.send(_loc2_,"receiveExtendBag");
      }
      
      public static function receiveExtendBagTimeRes(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "time":_loc4_,
                  "type":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveExtendBagTime");
               PromptControl.getInstance().autoDestroyText("续费成功，扩展背包剩余时间延长" + _loc4_ + "天");
               break;
            case 1:
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("能量不足，通关战魂殿和远航副本可获得能量");
         }
      }
      
      public static function receiveExtendBagUpgradeRes(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "index":_loc3_,
                  "type":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveExtendBagUp");
               PromptControl.getInstance().autoDestroyText("升级成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("该背包不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("该扩展背包已达到最高等级");
               break;
            case 3:
               if(_loc4_ == 1)
               {
                  PromptControl.getInstance().autoDestroyText("背包拓展魔卡不足");
                  ExtendBagModule.getInstance().openExtendBagPanel();
               }
               if(_loc4_ == 5)
               {
                  PromptControl.getInstance().autoDestroyText("时装背包拓展魔卡不足");
                  ExtendBagModule.getInstance().openFashionExtendBagPanel();
               }
         }
      }
   }
}

