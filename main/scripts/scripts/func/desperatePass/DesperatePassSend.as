package func.desperatePass
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class DesperatePassSend
   {
      
      public function DesperatePassSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30340);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestMatch(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30342);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSoul(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30344);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSelectSkillOrBuff(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30348);
         _loc2_.writeInt(param1);
         trace("选择技能位置：" + param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestRankData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30350);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExchData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30352);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExchangeById(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30354);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

