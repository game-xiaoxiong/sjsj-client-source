package newFunc.QixiActivity
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class QixiActivitySend
   {
      
      public function QixiActivitySend()
      {
         super();
      }
      
      public static function requestRedLineData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8918);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRedLineLinkWeave() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8920);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRedLineLinkWeaveReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8922);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRedLineLink(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8924);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestRedLineLinkReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8926);
         SendData.sendGameData(_loc1_);
      }
   }
}

