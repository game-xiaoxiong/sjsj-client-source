package net.protocol.activity.explore
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class ExploreSend
   {
      
      public function ExploreSend()
      {
         super();
      }
      
      public static function requestChangeHint() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8325);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExplore(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8326);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetExporeTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8327);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetExploreData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8328);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestPutRight(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8331);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

