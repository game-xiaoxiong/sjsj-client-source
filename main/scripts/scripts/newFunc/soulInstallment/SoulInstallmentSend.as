package newFunc.soulInstallment
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class SoulInstallmentSend
   {
      
      public function SoulInstallmentSend()
      {
         super();
      }
      
      public static function requestSoulStagePayData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8941);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSoulStagePay(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8943);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestSoulStagePayRenewal(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8945);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSoulStagePayNormalData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9018);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSoulStageNormalPay(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9020);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestSoulUpQuality(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(6671);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

