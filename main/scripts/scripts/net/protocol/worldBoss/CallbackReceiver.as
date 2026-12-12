package net.protocol.worldBoss
{
   import control.worldBoss.WorldBossControl;
   import flash.utils.ByteArray;
   import net.Gateway;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5469,onGetBossAppearTime);
         Gateway.register(5471,onEnterWorldBossScene);
         Gateway.register(5481,onGetNextEnterBossTime);
      }
      
      public static function onGetBossAppearTime(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         WorldBossControl.getInstance().receiveAppearTime(_loc4_,_loc2_,_loc5_,_loc3_);
      }
      
      public static function onEnterWorldBossScene(param1:ByteArray) : void
      {
         WorldBossControl.getInstance().receiveEnterWorldBossScene();
      }
      
      public static function onGetNextEnterBossTime(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         WorldBossControl.getInstance().receiveNextEnterTime(_loc2_);
      }
   }
}

