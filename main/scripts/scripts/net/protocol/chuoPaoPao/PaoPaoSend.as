package net.protocol.chuoPaoPao
{
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import net.BufferFactory;
   import net.SendData;
   
   public class PaoPaoSend
   {
      
      public function PaoPaoSend()
      {
         super();
      }
      
      public static function requestPaoPaoData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8408);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTotalReward(param1:int, param2:Dictionary) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8406);
         _loc3_.writeByte(param1);
         for(var _loc4_ in param2)
         {
            if(!param2[_loc4_])
            {
               continue;
            }
            _loc3_.writeInt(int(_loc4_));
            switch(int(_loc4_) - 1)
            {
               case 0:
                  _loc3_.writeInt(int(param2[_loc4_]) * 500);
                  break;
               case 4:
                  _loc3_.writeInt(int(param2[_loc4_]) * 200);
                  break;
               default:
                  _loc3_.writeInt(int(param2[_loc4_]));
            }
         }
         SendData.sendGameData(_loc3_);
      }
   }
}

