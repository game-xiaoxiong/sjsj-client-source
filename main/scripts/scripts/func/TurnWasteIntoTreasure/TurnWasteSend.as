package func.TurnWasteIntoTreasure
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class TurnWasteSend
   {
      
      public function TurnWasteSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8869);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTaskReward(param1:int, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8871);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2.length);
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            _loc3_.writeUnsignedInt(param2[_loc4_].id);
            _loc3_.writeUnsignedInt(param2[_loc4_].curHeapNum);
            _loc4_++;
         }
         SendData.sendGameData(_loc3_);
      }
   }
}

