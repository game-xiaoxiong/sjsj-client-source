package net.protocol.planttree
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class PlantTreeSend
   {
      
      public function PlantTreeSend()
      {
         super();
      }
      
      public static function requestPlantTreeData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8440);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetTree(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8442);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetTreeFruit(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8444);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

