package newFunc.iceCreamParty
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class IceCreamPartySend
   {
      
      public function IceCreamPartySend()
      {
         super();
      }
      
      public static function requestMonopolyData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8930);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestThrowMonopoly(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8932);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestMonopolyProReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9464);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestMonopolyExch(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9466);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestMonopolySkip(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9468);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

