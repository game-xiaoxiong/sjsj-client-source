package net.protocol.mall
{
   import control.HintTextControl;
   import control.gp.GPControl;
   import control.mall.MallDataControl;
   import flash.utils.ByteArray;
   import func.anniversary2.Anniversary2Controller;
   import func.solaTermGiftBag.SolaTermGiftBagControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import utils.ByteArrayUtilsForRead;
   
   public class MallCallback
   {
      
      private static const PACKAGE_STR:String = "protocol.mall.CallbackReceiver";
      
      public function MallCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(3841,receiveBuyItem);
         Gateway.register(3843,receiveItemRank);
         Gateway.register(8312,onGPDiscountBuyResult);
         Gateway.register(3852,receive_mall_special_data);
         Gateway.register(3855,receive_mall_count_data);
      }
      
      private static function receive_mall_count_data(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            MallDataControl.getInstance().resetBuyCnt(_loc2_,_loc5_);
            _loc4_++;
         }
         SolaTermGiftBagControl.getInstance().upDate();
      }
      
      private static function receive_mall_special_data(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            MallDataControl.getInstance().resetSpecialBuyCnt(_loc2_,_loc5_);
            _loc4_++;
         }
         ShopControl.getInstance().updateAllSpecialMall();
         Anniversary2Controller.instance.updateSpecialMall();
      }
      
      public static function receiveBuyItem(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         showBuyItemRes(_loc2_);
      }
      
      public static function showBuyItemRes(param1:int) : void
      {
         var _loc2_:* = null;
         switch(param1.toString())
         {
            case "0":
               HintTextControl.getInstance().showMsgById(902);
               ShopControl.getInstance().receiveBuySuccess();
               if(SolaTermGiftBagControl.getInstance().mallList)
               {
                  MallSend.sendMallCountData(SolaTermGiftBagControl.getInstance().mallList);
               }
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("购买失败");
               break;
            case "-2":
               break;
            case "-4":
               if(GPControl.getInstance().myGPData.vipLevel >= 5)
               {
                  HintTextControl.getInstance().showMsgById(2506);
               }
               else
               {
                  HintTextControl.getInstance().showMsgById(2504,GPControl.getInstance().openQuickPayPanel);
               }
               break;
            case "-5":
               HintTextControl.getInstance().showMsgById(903);
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("货币不足啦！");
               break;
            case "-11":
               PromptControl.getInstance().autoDestroyText("参数错误");
               break;
            case "-12":
               PromptControl.getInstance().autoDestroyText("背包物品不存在");
               break;
            case "-13":
               PromptControl.getInstance().autoDestroyText("兑换物品不足");
               break;
            case "-14":
               PromptControl.getInstance().autoDestroyText("背包空格不足");
               break;
            case "-7":
               PromptControl.getInstance().autoDestroyText("活动已过期");
               break;
            case "-8":
               PromptControl.getInstance().autoDestroyText("购买失败，抵扣道具不足");
               break;
            case "-9":
               HintTextControl.getInstance().showMsgById(909);
               break;
            default:
               PromptControl.getInstance().debugText("未知错误:" + param1);
         }
      }
      
      public static function receiveItemRank(param1:ByteArray) : void
      {
      }
      
      public static function onGPDiscountBuyResult(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - 1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("你的GP剩余天数不够，无法购买该物品");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("购买失败");
               break;
            default:
               showBuyItemRes(_loc2_);
         }
      }
   }
}

