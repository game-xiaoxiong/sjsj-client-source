package ui.soul.soulInfo
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class SoulShopCallback
   {
      
      public function SoulShopCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5799,onSoulShopExchange);
         Gateway.register(5797,onSoulImproveQuality);
         Gateway.register(5800,onSoulPointNum);
         Gateway.register(5803,onOpenSecondSoulPorce);
         Gateway.register(5805,onSelectSoulPorce);
      }
      
      private static function onSoulShopExchange(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "id":_loc4_
               });
               ReportLogUtils.send(_loc3_,"soulShopExchange");
               SoulShopControl.getInstance().update();
               prompt("兑换成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("道具不足");
               break;
            case 3:
               prompt("背包满");
         }
      }
      
      private static function onSoulImproveQuality(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = param1.readShort();
         var _loc7_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soulIdOfImprove":_loc7_,
                  "soulAbilityId":_loc6_,
                  "itemId":_loc4_,
                  "itemNum":_loc5_
               });
               ReportLogUtils.send(_loc3_,"soulImproveQuality");
               SoulControl.getInstance().updateImproveQualityPanel();
               prompt("提升成功");
               break;
            case 1:
               prompt("魂解未解放");
               break;
            case 2:
               prompt("道具错误");
               break;
            case 3:
               prompt("该品质无法使用此道具");
               break;
            case 4:
               prompt("已达到最大等级");
               break;
            case 5:
               prompt("道具不足");
         }
      }
      
      private static function onSoulPointNum(param1:ByteArray) : void
      {
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "soulId":_loc6_,
            "num":_loc4_,
            "qualityBefore":_loc5_,
            "qualityAfter":_loc3_
         });
         ReportLogUtils.send(_loc2_,"soulImproveQuality");
      }
      
      private static function onOpenSecondSoulPorce(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = param1.readShort();
         var _loc5_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "type":_loc5_,
                  "soulId":_loc7_,
                  "newPosId":_loc6_,
                  "oldPosId":_loc4_
               });
               ReportLogUtils.send(_loc3_,"OpenSoulPorce");
               prompt("开启成功");
               break;
            case 1:
               prompt("武魂等级不足");
               break;
            case 2:
               prompt("已开启");
               break;
            case 3:
               prompt("元宝不足");
               break;
            case 4:
               prompt("背包空间不足");
               break;
            case 5:
               prompt("魂力神石不足");
         }
      }
      
      private static function onSelectSoulPorce(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "pos":_loc4_,
                  "pos1Id":_loc5_,
                  "pos2Id":_loc6_,
                  "soulId":_loc7_
               });
               ReportLogUtils.send(_loc3_,"SetSoulPorce");
               prompt("设置成功");
               break;
            case 1:
               prompt("该孔位未开启");
               break;
            case 2:
               prompt("已出战该魂解");
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

