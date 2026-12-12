package newFunc.animalCamp
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class AnimalCampSend
   {
      
      public function AnimalCampSend()
      {
         super();
      }
      
      public static function requestBeastBagData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1170);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestUnifyBeastSetProd(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30600);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestUnifyBeastRetriveProd(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30602);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestUnifyBeastReduceTimeProd(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30604);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestEquipSoulBeast(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1172);
         _loc4_.writeUnsignedInt(param1);
         _loc4_.writeUnsignedInt(param2);
         _loc4_.writeUnsignedInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestBeastBagAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1180);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBeastBagAbandon(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1182);
         _loc2_.writeInt(param1.length);
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_.writeInt(param1[_loc3_]);
            _loc3_++;
         }
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBeastQualification(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1188);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBeastSelsectAbility(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1212);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBeastExchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1222);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

