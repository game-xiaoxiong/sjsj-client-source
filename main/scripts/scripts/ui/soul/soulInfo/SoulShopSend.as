package ui.soul.soulInfo
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class SoulShopSend
   {
      
      public function SoulShopSend()
      {
         super();
      }
      
      public static function requestSoulShopExchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5798);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSoulImproveQuality(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(5796);
         _loc4_.writeShort(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestOpenSencondSoulForce(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5802);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestSetSoulForcePos(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5804);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

