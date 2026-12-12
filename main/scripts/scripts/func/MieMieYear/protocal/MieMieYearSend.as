package func.MieMieYear.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class MieMieYearSend
   {
      
      public function MieMieYearSend()
      {
         super();
      }
      
      public static function getPinkBagData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8785);
         SendData.sendGameData(_loc1_);
      }
      
      public static function hangPinkBag(param1:uint) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8787);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getRedBag(param1:uint) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8789);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getPinkBag() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8791);
         SendData.sendGameData(_loc1_);
      }
   }
}

