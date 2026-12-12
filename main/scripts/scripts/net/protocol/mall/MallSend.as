package net.protocol.mall
{
   import control.gp.GPControl;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import ui.log.LogManager;
   import utils.ByteArrayUtils;
   
   public class MallSend
   {
      
      private static const PACKAGE_STR:String = "protocol.mall.Send";
      
      public function MallSend()
      {
         super();
      }
      
      public static function buyItem(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = new ByteArray();
         _loc4_.endian = "littleEndian";
         ByteArrayUtils.writeMETHOD(_loc4_,3840);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
         GPControl.getInstance().saveBeforeGPInfo();
         LogManager.logTrace("protocol.mall.Send","购物：",param2,param3);
      }
      
      public static function buyGPRecountItem(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8311);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function buyItemAndUse(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = new ByteArray();
         _loc4_.endian = "littleEndian";
         ByteArrayUtils.writeMETHOD(_loc4_,3847);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
         trace("购买并使用物品mallId:",param1," id:",param2," num:",param3);
      }
      
      public static function buyMultiItem(param1:Array) : void
      {
         var _loc2_:Object = null;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(3848);
         _loc3_.writeInt(param1.length);
         for each(_loc2_ in param1)
         {
            trace("购买并使用物品mallId:",_loc2_.mallId," index:",_loc2_.index," num:",_loc2_.num);
            MallSend.buyItem(_loc2_.mallId,_loc2_.index,_loc2_.num);
         }
      }
      
      public static function getRank() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(3842);
         SendData.sendGameData(_loc1_);
         LogManager.logTrace("protocol.mall.Send","获取销售排行榜");
      }
      
      public static function sendOpenMall(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3844);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
         LogManager.logTrace("protocol.mall.Send","发送商城点击");
      }
      
      public static function sendMallLabelClick(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(3845);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
         LogManager.logTrace("protocol.mall.Send","发送商城label点击");
      }
      
      public static function sendMallChargeClick(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3846);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
         LogManager.logTrace("protocol.mall.Send","发送商城充值点击");
      }
      
      public static function requestSpecialMallData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(3851);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendMallCountData(param1:Array, param2:int = 4) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(3854);
         _loc3_.writeUnsignedInt(param2);
         _loc4_ = 0;
         while(_loc4_ < param2)
         {
            _loc3_.writeUnsignedInt(param1[_loc4_]);
            _loc4_++;
         }
         SendData.sendGameData(_loc3_);
      }
   }
}

