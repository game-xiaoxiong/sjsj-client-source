package newFunc.teamHall
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class TeamHallSend
   {
      
      public function TeamHallSend()
      {
         super();
      }
      
      public static function requestTeamList(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30320);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestTeamListByPassId(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30322);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestChangeRoom(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30324);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestStartMatch(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30326);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestQuickMatch(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30328);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

