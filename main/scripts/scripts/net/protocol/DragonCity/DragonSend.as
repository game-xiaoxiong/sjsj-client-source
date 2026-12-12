package net.protocol.DragonCity
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import ui.prompt.PromptControl;
   
   public class DragonSend
   {
      
      public function DragonSend()
      {
         super();
      }
      
      public static function requestDragonData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8737);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestPickEgg(param1:int) : void
      {
         PromptControl.getInstance().debugText("你捡了 " + param1 + " 的蛋");
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8741);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestCrackEgg(param1:Boolean) : void
      {
         var _loc2_:int = param1 ? 1 : 0;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8745);
         _loc3_.writeInt(_loc2_);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestTrain(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(8747);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
   }
}

