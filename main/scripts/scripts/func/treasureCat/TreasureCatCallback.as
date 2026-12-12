package func.treasureCat
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class TreasureCatCallback
   {
      
      public function TreasureCatCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30641,receiveAllData);
         Gateway.register(30643,receiveAdd);
         Gateway.register(30645,receiveBuy);
         Gateway.register(30649,receiveClearCart);
         Gateway.register(30651,receiveSelect);
         Gateway.register(30913,receiveReset);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc13_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc12_:int = 0;
         var _loc14_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc9_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc9_)
         {
            _loc13_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc2_[_loc13_] = _loc7_;
            _loc4_++;
         }
         var _loc10_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc10_)
         {
            _loc12_ = param1.readInt();
            _loc14_ = param1.readInt();
            _loc11_ = param1.readInt();
            _loc3_.push([_loc12_,_loc14_,_loc11_]);
            _loc5_++;
         }
         var _loc8_:int = param1.readShort();
         var _loc6_:int = param1.readInt();
         TreasureCatControl.getInstance().m_resetStatus = _loc8_;
         TreasureCatControl.getInstance().m_costCurrentTurn = _loc6_;
         TreasureCatControl.getInstance().m_goodList = _loc2_;
         TreasureCatControl.getInstance().m_cartGoodList = _loc3_;
         TreasureCatControl.getInstance().getTotalPrice();
         TreasureCatControl.getInstance().updatePanel();
         TreasureCatControl.getInstance().updateSelectPanel();
      }
      
      private static function receiveAdd(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("配置不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("数量已达上限");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveBuy(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:String = "";
         var _loc10_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc3_ = _loc3_ + _loc5_ + ":" + _loc8_ + ",";
            _loc6_++;
         }
         switch(_loc10_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "disCount":_loc9_,
                  "totalPrice":_loc7_,
                  "goodInfoArr":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveTreasureCat");
               PromptControl.getInstance().autoDestroyText("结算成功");
               TreasureCatControl.getInstance().ClearShop();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("购物车为空，请先选购商品");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("元宝不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc10_);
         }
      }
      
      private static function receiveClearCart(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               TreasureCatControl.getInstance().ClearShop();
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc2_);
         }
      }
      
      private static function receiveSelect(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("商品错误");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc2_);
         }
      }
      
      private static function receiveReset(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "reSet":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveTreasureCat");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已重置");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("花费的元宝不足");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc3_);
         }
      }
   }
}

