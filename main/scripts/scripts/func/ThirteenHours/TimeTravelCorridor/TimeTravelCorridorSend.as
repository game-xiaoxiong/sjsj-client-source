package func.ThirteenHours.TimeTravelCorridor
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class TimeTravelCorridorSend
   {
      
      public function TimeTravelCorridorSend()
      {
         super();
      }
      
      public static function requestEnterPoint(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9249);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requsetSetSoulData(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:String = null;
         var _loc4_:ByteArray = BufferFactory.createBufferEx(9251);
         var _loc2_:int = int(param1.length);
         _loc4_.writeShort(_loc2_);
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc6_ = int(param1[_loc5_][0]);
            _loc3_ = param1[_loc5_][1];
            _loc4_.writeShort(_loc6_);
            _loc4_.writeUTF(_loc3_);
            _loc5_++;
         }
         SendData.sendGameData(_loc4_);
      }
      
      public static function requsetSetBuff(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9253);
         _loc2_.writeShort(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requsetRecoverSoulHP(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9255);
         _loc2_.writeShort(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requsetReset() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9257);
         SendData.sendGameData(_loc1_);
      }
   }
}

