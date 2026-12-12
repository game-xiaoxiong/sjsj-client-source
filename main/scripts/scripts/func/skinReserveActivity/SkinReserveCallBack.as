package func.skinReserveActivity
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.specialReward.SpecialRewardControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class SkinReserveCallBack
   {
      
      public function SkinReserveCallBack()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30287,OnOrderDiscountData);
         Gateway.register(30289,OnOrderDiscountBook);
         Gateway.register(30291,OnOrderDiscountBuy);
      }
      
      private static function OnOrderDiscountData(param1:ByteArray) : void
      {
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         SkinReserveControl.getInstance.receiveDataNew(_loc6_,_loc2_,_loc3_,_loc4_,_loc5_);
         if(_loc6_ == 2 && _loc2_ == 1 && _loc3_ == 0)
         {
            SpecialRewardControl.getInstance().updateCount(43,1);
         }
         else
         {
            SpecialRewardControl.getInstance().updateCount(43,0);
         }
      }
      
      private static function OnOrderDiscountBook(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("预约成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc2_,"OrderDiscountBook");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("不是预约阶段");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经预约过了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("元宝不够");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("预约失败");
               return;
         }
      }
      
      private static function OnOrderDiscountBuy(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("购买成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "buyType":(_loc5_ == 1 ? "皮肤" : "皮肤+武魂"),
                  "money":_loc3_
               });
               ReportLogUtils.send(_loc2_,"OrderDiscountBuy");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("不是购买阶段");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有预约");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已经购买过了");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("元宝不足");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("购买失败");
               return;
         }
      }
   }
}

