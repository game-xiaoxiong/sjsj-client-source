package net.protocol.chuochuowo
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import func.chuochuowo.changeAbility.ChangeAbilityModule;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   import net.Gateway;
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
      
      public static function initRegisters() : void
      {
         Gateway.register(8288,onUpdateScratchData);
         Gateway.register(8290,onScratchSoul);
         Gateway.register(8292,onScratchSunCe);
         Gateway.register(8294,onScratchExchange);
         Gateway.register(8296,onScratchExtendAbility);
      }
      
      private static function onUpdateScratchData(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc18_:int = 0;
         var _loc15_:int = 0;
         var _loc9_:int = 0;
         var _loc14_:int = 0;
         var _loc16_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc12_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc13_:Array = [0,0];
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:String = "";
         _loc5_ = 0;
         while(_loc5_ < _loc10_)
         {
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc13_[_loc6_ - 1] = ByteArrayUtilsForRead.readInt(param1);
            _loc7_ += _loc6_ + ":" + _loc13_[_loc6_ - 1] + ",";
            _loc5_++;
         }
         _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc11_:Dictionary = new Dictionary();
         var _loc8_:Dictionary = new Dictionary();
         var _loc17_:String = "";
         _loc4_ = 0;
         while(_loc4_ < _loc10_)
         {
            _loc18_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc15_ = int(ByteArrayUtilsForRead.readInt(param1));
            if(_loc15_ != 0)
            {
               _loc8_[_loc18_] = _loc15_;
               _loc17_ += _loc18_ + ":" + _loc15_ + ",";
            }
            _loc4_++;
         }
         _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc4_ = 0;
         while(_loc4_ < _loc10_)
         {
            _loc9_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc14_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc11_[_loc9_] = _loc14_;
            _loc4_++;
         }
         ChuoChuoWoModule.getInstance().receiveChuoChuoWoData(_loc16_,_loc12_,_loc3_,_loc13_,_loc8_,_loc11_);
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "avatarRes":_loc17_,
            "keyRes":_loc7_,
            "consume":_loc16_,
            "charge":_loc12_
         });
         ReportLogUtils.send(_loc2_,"receiveChuoChuoWoDetail");
      }
      
      private static function onScratchSoul(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = int(ByteArrayUtilsForRead.readShort(param1));
         _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "_avatarId":_loc4_,
            "_ret":_loc3_
         });
         ReportLogUtils.send(_loc2_,"receiveChuoChuoWo");
         ChuoChuoWoModule.getInstance().receiveScratchSoul(_loc3_,_loc4_);
      }
      
      private static function onScratchSunCe(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功！");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Num":_loc4_,
                  "GetBigReward":"夜明珠"
               });
               ReportLogUtils.send(_loc2_,"receiveChuoChuoWo");
               ChuoChuoWoModule.getInstance().liushanSuccess();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("充值元宝不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经到了最大值咯！");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取不成功");
         }
      }
      
      private static function onScratchExchange(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         _loc3_ = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ExchangeId":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveChuoChuoWo");
               ChuoChuoWoModule.getInstance().exchangeSuccess();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("请选择正确的组合");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("礼物数不够");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满，快去清理一下背包吧！");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("兑换奖励已达上限");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("兑换不成功");
         }
      }
      
      private static function onScratchExtendAbility(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         _loc2_ = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().debugText("兑换成功");
               break;
            case 1:
               PromptControl.getInstance().debugText("规则不符合");
               break;
            case 2:
               PromptControl.getInstance().debugText("武魂数不够");
               PromptControl.getInstance().autoDestroyText("徐晃头像不够，快去探宝吧~");
               break;
            case 11:
               PromptControl.getInstance().debugText("无这个魂解");
               break;
            case 12:
               PromptControl.getInstance().debugText("无武魂珠");
               break;
            case 13:
               PromptControl.getInstance().debugText("未开放魂解");
               break;
            default:
               PromptControl.getInstance().debugText("兑换不成功");
         }
         if(_loc2_ == 0)
         {
            ChangeAbilityModule.getInstance().changeSuccess();
            ChuoChuoWoModule.getInstance().exchangeSuccess();
         }
         else
         {
            ChangeAbilityModule.getInstance().changeFail();
            PromptControl.getInstance().debugText("兑换不成功，哈哈");
         }
      }
   }
}

