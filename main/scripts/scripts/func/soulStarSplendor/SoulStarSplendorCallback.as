package func.soulStarSplendor
{
   import control.AchieveRewardControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.HashMap;
   import utils.ReportLogUtils;
   
   public class SoulStarSplendorCallback
   {
      
      public function SoulStarSplendorCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9237,onSoulStarSplendorData);
         Gateway.register(9229,onSoulStarSplendorBag);
         Gateway.register(9231,onSoulStarSplendorUp);
         Gateway.register(9233,onSoulStarSplendorLottery);
         Gateway.register(9235,onSoulStarSplendorExchange);
      }
      
      private static function onSoulStarSplendorLottery(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc12_:* = null;
         var _loc11_:PropBaseData = null;
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:int = param1.readByte();
         var _loc10_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc13_:String = "";
         SoulStarSplendorControl.getInstance().lotteryList = [];
         switch(_loc2_)
         {
            case 0:
               _loc5_ = [];
               _loc4_ = 0;
               _loc8_ = 0;
               _loc9_ = 0;
               while(_loc9_ < _loc6_)
               {
                  _loc7_ = param1.readInt();
                  _loc4_ = param1.readInt();
                  _loc8_ = param1.readInt();
                  _loc11_ = GameData.g_propList.getProp(_loc4_);
                  if(_loc11_)
                  {
                     _loc11_.curHeapNum = _loc8_;
                     SoulStarSplendorControl.getInstance().lotteryItem = _loc11_;
                     if(_loc9_ > 0)
                     {
                        _loc13_ += ",";
                     }
                     _loc13_ += _loc11_.name + "x" + _loc11_.curHeapNum;
                     _loc5_.push(_loc11_);
                  }
                  SoulStarSplendorControl.getInstance().lotteryList.push(_loc7_);
                  _loc9_++;
               }
               if(_loc5_.length > 1)
               {
                  SoulStarSplendorControl.getInstance()._isShow = false;
                  AchieveRewardControl.getInstance().openInfoPanel(_loc5_);
                  SoulStarSplendorControl.getInstance().updateLotteryLeftCount();
               }
               break;
            case 1:
               prompt("道具不足");
               break;
            case 2:
               prompt("背包满");
               break;
            default:
               prompt("抽奖失败" + _loc2_);
         }
         SoulStarSplendorControl.getInstance().updateLotteryData();
         SoulStarSplendorControl.getInstance()._isShow = true;
         if(_loc2_ == 0)
         {
            _loc3_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "lottery":_loc13_,
               "leftNum":_loc10_
            });
            ReportLogUtils.send(_loc3_,"soulStarSplendorLottery");
         }
      }
      
      private static function onSoulStarSplendorData(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         SoulStarSplendorControl.getInstance().setSoulStarSplendorData(_loc3_,_loc2_);
         SoulStarSplendorControl.getInstance().update();
      }
      
      private static function onSoulStarSplendorBag(param1:ByteArray) : void
      {
         var _loc3_:HashMap = ByteArrayUtils.readHashMapEx(param1,2,2,2);
         for(var _loc2_ in _loc3_.content)
         {
            SoulStarSplendorBackPackData.getInstance().receiveMaterial(_loc2_,_loc3_.getValue(_loc2_));
         }
         SoulStarSplendorControl.getInstance().updateBackPack();
         SoulControl.getInstance().foundSoulUpdate();
      }
      
      private static function onSoulStarSplendorUp(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readByte(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc2_)
         {
            case 0:
               prompt("成功点亮魂轨");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "itemId":_loc4_,
                  "curId":_loc6_,
                  "num":_loc5_
               });
               ReportLogUtils.send(_loc3_,"soulStarSplendorUp");
               SoulControl.getInstance().foundSoulUpdate();
               SoulAttrCalculater.getInstance().calcAttr(SoulModel.getInstance().curShowSoul.ball);
               break;
            case 1:
               prompt("该武魂无法铸魂");
               break;
            case 2:
               prompt("星辉碎片不足");
               break;
            case 3:
               prompt("已达到最大星级");
               break;
            default:
               prompt("失败" + _loc2_);
         }
      }
      
      private static function onSoulStarSplendorExchange(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readByte(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc2_)
         {
            case 0:
               prompt("兑换成功");
               SoulStarSplendorControl.getInstance().closeExchangePanel();
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "itemId":_loc4_,
                  "itemCount":_loc6_,
                  "leftNum":_loc5_
               });
               ReportLogUtils.send(_loc3_,"soulStarSplendorExchange");
               break;
            case 1:
               prompt("道具不足");
               break;
            case 2:
               prompt("背包满");
               break;
            default:
               prompt("兑换失败" + _loc2_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

