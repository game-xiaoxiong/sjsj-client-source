package newFunc.soulInstallment
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class SoulInstallmentCallback
   {
      
      public function SoulInstallmentCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8942,onReceiverSoulStagePayData);
         Gateway.register(8944,onReceiverSoulStagePay);
         Gateway.register(8946,onReceiverSoulStagePayRenewal);
         Gateway.register(9019,onReceiverSoulStagePayNormalData);
         Gateway.register(9021,onReceiverSoulStageNormalPay);
         Gateway.register(6672,onReceiverSoulUpQuality);
      }
      
      private static function onReceiverSoulStagePayData(param1:ByteArray) : void
      {
         var _loc2_:Array = [];
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         _loc2_.push(_loc5_,_loc3_,_loc4_);
         SoulInstallmentControl.getInstance().nowData = _loc2_;
         SoulInstallmentControl.getInstance().update();
      }
      
      private static function onReceiverSoulStagePayRenewal(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc9_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc10_:String = param1.readUTF();
         var _loc8_:int = param1.readInt();
         switch(_loc9_)
         {
            case 0:
               prompt("购买成功");
               SoulInstallmentControl.getInstance().updateSubPanel();
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "quality":_loc2_,
                  "totalMonth":_loc7_,
                  "payMonth":_loc6_,
                  "cost":_loc5_,
                  "index":_loc4_,
                  "diff":_loc10_,
                  "soulId":_loc8_
               });
               ReportLogUtils.send(_loc3_,"SoulStagePayRenewal");
               SoulInstallmentControl.getInstance().closeSubPanel();
               break;
            case 1:
               prompt("该位置不是武魂");
               break;
            case 2:
               prompt("已完成");
               break;
            case 3:
               prompt("元宝不足");
               break;
            default:
               prompt("错误" + _loc9_);
         }
      }
      
      private static function onReceiverSoulStagePayNormalData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:Array = [];
         _loc8_ = param1.readInt();
         _loc3_ = param1.readInt();
         _loc4_ = param1.readInt();
         _loc9_ = param1.readInt();
         _loc2_.push(_loc8_,_loc3_,_loc4_,_loc9_);
         SoulInstallmentControl.getInstance().nowNormalData = _loc2_;
         SoulInstallmentControl.getInstance().updateNormal();
         var _loc7_:Array = [];
         if(_loc3_ > 0)
         {
            _loc7_[_loc8_] = [_loc8_,_loc3_,_loc4_,_loc9_];
         }
         var _loc5_:int = param1.readInt();
         if(_loc5_ > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc8_ = param1.readInt();
               _loc3_ = param1.readInt();
               _loc4_ = param1.readInt();
               _loc9_ = param1.readInt();
               _loc7_[_loc8_] = [_loc8_,_loc3_,_loc4_,_loc9_];
               _loc6_++;
            }
         }
         SoulInstallmentControl.getInstance().upQualityData = _loc7_;
      }
      
      private static function onReceiverSoulStageNormalPay(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc7_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         switch(_loc7_)
         {
            case 0:
               prompt("付款成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "quality":_loc2_,
                  "totalMonth":_loc5_,
                  "cost":_loc4_,
                  "soulId":_loc6_
               });
               ReportLogUtils.send(_loc3_,"SoulStagePayNormal");
               break;
            case 1:
               prompt("传值错误");
               break;
            case 2:
               prompt("已购买");
               break;
            case 3:
               prompt("元宝不足");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("错误" + _loc7_);
         }
      }
      
      private static function onReceiverSoulStagePay(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               prompt("付款成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "quality":_loc2_,
                  "totalMonth":_loc5_,
                  "cost":_loc4_
               });
               ReportLogUtils.send(_loc3_,"SoulStagePay");
               break;
            case 1:
               prompt("传值错误");
               break;
            case 2:
               prompt("已购买");
               break;
            case 3:
               prompt("元宝不足");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("错误" + _loc6_);
         }
      }
      
      private static function onReceiverSoulUpQuality(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("提升品质成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "payedMonth":_loc6_,
                  "cost":_loc3_,
                  "soulId":_loc4_
               });
               ReportLogUtils.send(_loc2_,"SoulStageUpQualityPay");
               SoulInstallmentControl.getInstance().closeSubPanel();
               break;
            case 1:
               prompt("找不到升级武魂");
               break;
            case 2:
               prompt("武魂未购买");
               break;
            case 3:
               prompt("元宝不足");
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

