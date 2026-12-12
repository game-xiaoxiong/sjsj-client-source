package net.protocol.newTask
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.newTask.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendGetNewTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1569);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGetMissionReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1572);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendCheckMissionBranchLine(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9209);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGetMissionList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1574);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendPanelMissionCompleted(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1576);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGradualOpen(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(538);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestLineFinishList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1579);
         SendData.sendGameData(_loc1_);
      }
   }
}

