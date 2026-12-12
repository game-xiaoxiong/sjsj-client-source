package ui.newTower.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class NewTowerSend
   {
      
      public function NewTowerSend()
      {
         super();
      }
      
      public static function requestNewTowerData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5500);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestEnterNewTower() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5505);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestClearGp(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5531);
         _loc2_.writeShort(param1.length);
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_.writeShort(param1[_loc3_]);
            _loc3_++;
         }
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestYestReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5503);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestClueReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5506);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestOpenTheDoor(param1:int = 1) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5508);
         _loc2_.writeShort(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestRestart() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5510);
         SendData.sendGameData(_loc1_);
      }
   }
}

