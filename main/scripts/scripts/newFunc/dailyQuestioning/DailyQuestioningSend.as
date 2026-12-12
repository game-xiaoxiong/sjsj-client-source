package newFunc.dailyQuestioning
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class DailyQuestioningSend
   {
      
      public function DailyQuestioningSend()
      {
         super();
      }
      
      public static function requestBeastBagData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8906);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestUnifyBeastSetProd(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8908);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

