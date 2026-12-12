package func.secretShop.protocal
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.secretShop.SecretShopControl;
   import func.secretShop.data.ShopItem;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class SecretShopCallBack
   {
      
      public function SecretShopCallBack()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8524,receive_mysterious_trader_data);
         Gateway.register(8526,onRetST_MYSTERIOUS_TRADER_REFRESH);
         Gateway.register(8528,onRetST_MYSTERIOUS_TRADER_BUY);
         Gateway.register(8546,onRet_Get_Refresh);
      }
      
      private static function onRetST_MYSTERIOUS_TRADER_REFRESH(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int;
         switch((_loc4_ = int(ByteArrayUtilsForRead.readShort(param1))).toString())
         {
            case "0":
               SecretShopControl.getInstance().justTalk("客官，这是新一批的商品");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "refreshCount":_loc3_
               });
               ReportLogUtils.send(_loc2_,"secretShopRefresh");
               break;
            case "-1":
               SecretShopControl.getInstance().justTalk("没有其他货存了");
               break;
            case "-2":
               SecretShopControl.getInstance().justTalk("不好意思，缺少刷新卷轴");
         }
      }
      
      private static function onRetST_MYSTERIOUS_TRADER_BUY(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_.toString())
         {
            case "0":
               SecretShopControl.getInstance().justTalk("谢谢惠顾");
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("没有这个东西");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("已经买过了");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("购买失败");
               break;
            case "-4":
               PromptControl.getInstance().autoDestroyText("不能购买");
               break;
            case "-5":
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case "-6":
               PromptControl.getInstance().autoDestroyText("不够钱啦");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("未知错误");
         }
      }
      
      private static function receive_mysterious_trader_data(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc5_:ShopItem = null;
         var _loc3_:int = 0;
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc4_)
         {
            _loc5_ = new ShopItem();
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_.configId = ByteArrayUtilsForRead.readInt(param1);
            _loc5_.buyed = ByteArrayUtilsForRead.readInt(param1) == 1;
            _loc2_[_loc3_ - 1] = _loc5_;
            _loc8_++;
         }
         SecretShopControl.getInstance().receiveSecretShopData(_loc10_,_loc6_,_loc7_,_loc2_,_loc9_);
      }
      
      private static function onRet_Get_Refresh(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取失败");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已经领取过了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("领取成功");
         }
      }
   }
}

