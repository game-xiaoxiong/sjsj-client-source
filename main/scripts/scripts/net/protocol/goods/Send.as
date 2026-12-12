package net.protocol.goods
{
   import control.gp.GPControl;
   import data.DataChatMsg;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import ui.log.LogManager;
   import utils.ByteArrayUtils;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.goods.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestGoodsInfo(param1:int = 2) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1067);
         SendData.sendGameData(_loc2_);
         LogManager.logTrace("protocol.goods.Send","请求所有物品");
      }
      
      public static function requestChangeQuality(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1094);
         _loc3_.writeInt(param1.length);
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_.writeUTF(param1[_loc2_]);
            _loc2_++;
         }
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestRecoupData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8529);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRecoupReward(param1:String, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8531);
         _loc3_.writeUTF(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function getGoodsInfo(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1024);
         _loc2_.writeShort(param1);
         SendData.sendGameData(_loc2_);
         LogManager.logTrace("protocol.goods.Send","请求道具列表：",param1);
      }
      
      public static function SendGoodsShow(param1:DataChatMsg) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1042);
         var _loc2_:int = int(param1.goodsArr.length);
         var _loc4_:int = 0;
         _loc3_.writeByte(param1.channelId);
         _loc3_.writeByte(_loc2_);
         while(_loc4_ < _loc2_)
         {
            _loc3_.writeByte(param1.goodsArr[_loc4_][2]);
            _loc3_.writeShort(param1.goodsArr[_loc4_][1]);
            _loc4_++;
         }
         ByteArrayUtils.writeString(_loc3_,param1.msgStr);
         SendData.sendGameData(_loc3_);
         LogManager.logTrace("protocol.goods.Send","物品展示：");
      }
      
      public static function changeProp(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1025);
         _loc4_.writeByte(param1);
         _loc4_.writeShort(param2);
         _loc4_.writeShort(param3);
         SendData.sendGameData(_loc4_);
         LogManager.logTrace("protocol.goods.Send","发送移动道具：",param1,param2,param3);
      }
      
      public static function splitProp(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1032);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
         LogManager.logTrace("protocol.goods.Send","发送拆分道具：",param1,param2,param3);
      }
      
      public static function useFit(param1:int, param2:int, param3:int = 1) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1029);
         _loc4_.writeShort(param1);
         _loc4_.writeByte(param2);
         _loc4_.writeByte(param3);
         SendData.sendGameData(_loc4_);
         LogManager.logTrace("protocol.goods.Send","发送使用装备：",param1,param2);
      }
      
      public static function useRenew(param1:int, param2:Vector.<Point> = null) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1031);
         _loc3_.writeShort(param1);
         if(param2 && param2.length > 0)
         {
            _loc3_.writeInt(param2.length);
            _loc4_ = 0;
            while(_loc4_ < param2.length)
            {
               _loc3_.writeInt(param2[_loc4_].x);
               _loc3_.writeInt(param2[_loc4_].y);
               _loc4_++;
            }
         }
         SendData.sendGameData(_loc3_);
         LogManager.logTrace("protocol.goods.Send","发送使用消耗品：",param1);
      }
      
      public static function useSoulChoose(param1:int, param2:int, param3:int = 0) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1031);
         _loc4_.writeShort(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
         LogManager.logTrace("protocol.goods.Send","发送使用消耗品：",param1);
      }
      
      public static function useGmItem(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1031);
         _loc3_.writeShort(param1);
         _loc3_.writeUTF(param2);
         SendData.sendGameData(_loc3_);
         LogManager.logTrace("protocol.goods.Send","发送使用消耗品：",param1);
      }
      
      public static function takeoffFit(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1030);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
         LogManager.logTrace("protocol.goods.Send","发送人物脱下装备：",param1,param2);
      }
      
      public static function delProp(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1026);
         _loc4_.writeByte(param1);
         _loc4_.writeShort(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
         LogManager.logTrace("protocol.goods.Send","丢弃道具：",param1,param2,param3);
      }
      
      public static function sendBuy(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         var _loc6_:ByteArray = BufferFactory.createBufferEx(1043);
         _loc6_.writeInt(param1);
         _loc6_.writeInt(param2);
         _loc6_.writeInt(param3);
         _loc6_.writeInt(param4);
         _loc6_.writeInt(param5);
         SendData.sendGameData(_loc6_);
         GPControl.getInstance().saveBeforeGPInfo();
         LogManager.logTrace("protocol.goods.Send","发送购买道具信息：",param1,param2,param3);
      }
      
      public static function sendSell(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1045);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(1);
         _loc4_.writeShort(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
         LogManager.logTrace("protocol.goods.Send","发送出售道具信息：",param1,param2,param3);
      }
      
      public static function sendSortPackage(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1028);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
         LogManager.logTrace("protocol.goods.Send","发送背包整理请求",param1);
      }
      
      public static function soulFragSynth(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1109);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendIndebt() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8903);
         SendData.sendGameData(_loc1_);
      }
   }
}

