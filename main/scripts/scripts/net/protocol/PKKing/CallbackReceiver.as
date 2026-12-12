package net.protocol.PKKing
{
   import data.GameData;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import ui.room.PKKing.PKKingData;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(28737,initData);
         Gateway.register(28739,initExchange);
         Gateway.register(28741,exchangeResult);
         Gateway.register(827,playerDuelValue);
      }
      
      public static function initData(param1:ByteArray) : void
      {
         var _loc11_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc2_:int = 0;
         _loc7_ = param1.readByte();
         PKKingData.state = _loc7_;
         _loc11_ = param1.readInt();
         PKKingData.startTime1 = _loc11_;
         _loc9_ = param1.readInt();
         PKKingData.endTime1 = _loc9_;
         _loc10_ = param1.readInt();
         PKKingData.startTime2 = _loc10_;
         _loc8_ = param1.readInt();
         PKKingData.endTime2 = _loc8_;
         _loc4_ = param1.readInt();
         PKKingData.integral = _loc4_;
         _loc3_ = param1.readInt();
         PKKingData.duelValue = _loc3_;
         _loc6_ = param1.readInt();
         GameData.me.pkKingValue = _loc3_;
         PKKingData.todayIntegral = _loc6_;
         _loc12_ = param1.readInt();
         PKKingData.todayJoinNum = _loc12_;
         _loc13_ = param1.readInt();
         PKKingData.max_value = _loc13_;
         var _loc5_:int = param1.readInt();
         PKKingData.pre_month_value = _loc5_;
         PromptControl.getInstance().debugText("状态：" + PKKingData.state + "时间1：" + PKKingData.startTime1);
         PKKingControl.getInstance().updateData();
      }
      
      public static function initExchange(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = param1.readByte();
         PKKingData.shopProudct.length = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param1.readInt();
            _loc2_ = param1.readInt();
            PKKingData.shopProudct.push([_loc5_,_loc2_]);
            _loc4_++;
         }
         PKKingControl.getInstance().updateData();
      }
      
      public static function exchangeResult(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         _loc2_ = param1.readByte();
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("购买成功，已放入背包！");
            Send.getShoppingProduct();
            Send.getData();
         }
         else if(_loc2_ == 1)
         {
            PromptControl.getInstance().autoDestroyText("积分不足！");
         }
         else if(_loc2_ == 2)
         {
            PromptControl.getInstance().autoDestroyText("背包已满！");
         }
         else if(_loc2_ == 3)
         {
            PromptControl.getInstance().autoDestroyText("已经兑换过东西！");
         }
      }
      
      public static function playerDuelValue(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         PKKingData.catchUpPers = _loc2_;
         PKKingControl.getInstance().updateData();
      }
   }
}

