package net.protocol.game
{
   import data.ButtonLogData;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import utils.ByteArrayUtils;
   
   public class Send
   {
      
      private static var m_preX:int;
      
      private static var m_preTime:int;
      
      private static const PACKAGE_STR:String = "protocol.game.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendPingResult(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         var _loc6_:ByteArray = BufferFactory.createBufferEx(527);
         _loc6_.writeInt(param1);
         _loc6_.writeInt(param2);
         _loc6_.writeInt(param3);
         _loc6_.writeInt(param4);
         _loc6_.writeInt(param5);
         SendData.sendGameData(_loc6_);
      }
      
      public static function sendPKPingResult(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(540);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendPlayerAttackCancel(param1:int) : void
      {
      }
      
      public static function guideSoulSelect(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(528);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function guideStep(param1:int, param2:int) : void
      {
         if(param1 > 1000)
         {
            return;
         }
         var _loc3_:ByteArray = BufferFactory.createBufferEx(518);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function Movement(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:int, param7:int, param8:int, param9:int) : void
      {
         var _loc10_:ByteArray = BufferFactory.createBufferEx(769);
         _loc10_.writeInt(param1);
         _loc10_.writeInt(param2);
         _loc10_.writeShort(int(param3));
         _loc10_.writeInt(param4);
         _loc10_.writeInt(param5);
         _loc10_.writeInt(param6);
         _loc10_.writeInt(param7);
         _loc10_.writeInt(param8);
         _loc10_.writeByte(param9);
         SendData.sendGameData(_loc10_);
      }
      
      public static function monsterMove(param1:int, param2:Number, param3:Number, param4:Number, param5:int, param6:int, param7:int, param8:int = 0) : void
      {
         var _loc9_:ByteArray = BufferFactory.createBufferEx(1331);
         _loc9_.writeInt(param1);
         _loc9_.writeInt(param2);
         _loc9_.writeInt(param3);
         _loc9_.writeInt(int(param4));
         trace("发送怪物移动位置：x, " + param2 + "; y, " + param3 + "; h, " + param4 + ": time," + new Date().getTime() + "panelDir = " + param6);
         _loc9_.writeInt(param7);
         _loc9_.writeInt(param5);
         _loc9_.writeInt(param6);
         _loc9_.writeShort(param8);
         SendData.sendGameData(_loc9_);
      }
      
      public static function monsterCastSkill(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int = 0, param7:int = 0) : void
      {
         var _loc8_:ByteArray = BufferFactory.createBufferEx(1332);
         _loc8_.writeInt(param1);
         _loc8_.writeInt(param2);
         _loc8_.writeInt(param3);
         _loc8_.writeInt(param4);
         _loc8_.writeInt(param5);
         _loc8_.writeInt(param6);
         _loc8_.writeInt(param7);
         trace("发送怪物使用技能：id, " + param1 + "; skillId, " + param2);
         SendData.sendGameData(_loc8_);
      }
      
      public static function sendSysMark(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(536);
         _loc3_.writeInt(param1);
         _loc3_.writeByte(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendButtonLog(param1:Array) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(3850);
         _loc3_.writeInt(param1.length);
         for each(var _loc2_:ButtonLogData in param1)
         {
            _loc3_.writeInt(_loc2_.id);
            _loc3_.writeInt(_loc2_.numCount);
         }
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendFlyItemDisappearDropItem(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(36881);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendFlyItemAppear(param1:int, param2:int, param3:int, param4:int = 0) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(36883);
         _loc5_.writeInt(param1);
         _loc5_.writeInt(param2);
         _loc5_.writeInt(param3);
         _loc5_.writeInt(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function sendFlyItemHitGather(param1:int, param2:int, param3:int, param4:Array) : void
      {
         var _loc7_:int = 0;
         var _loc6_:ByteArray = BufferFactory.createBufferEx(36888);
         _loc6_.writeInt(param1);
         _loc6_.writeInt(param2);
         _loc6_.writeInt(param3);
         var _loc5_:int = int(param4.length);
         _loc6_.writeInt(_loc5_);
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc6_.writeInt(param4[_loc7_]);
            _loc7_++;
         }
         SendData.sendGameData(_loc6_);
      }
      
      public static function sendFlyItemDisappearAndCreat(param1:Array, param2:int, param3:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:ByteArray = BufferFactory.createBufferEx(36887);
         var _loc4_:int = int(param1.length);
         _loc5_.writeInt(_loc4_);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_.writeInt(param1[_loc6_]);
            _loc6_++;
         }
         _loc5_.writeInt(param2);
         _loc5_.writeInt(param3);
         SendData.sendGameData(_loc5_);
      }
      
      public static function sendFlyItemLifeCycle(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(36886);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendSynsTargetXY(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(36884);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendPickupDropItem(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ByteArray = null;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = BufferFactory.createBufferEx(1027);
            _loc3_.writeInt(param1[_loc2_]);
            SendData.sendGameData(_loc3_);
            _loc2_++;
         }
      }
      
      public static function sendPickupAllGetDropItem(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1103);
         _loc3_.writeInt(param1.length);
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_.writeInt(param1[_loc2_]);
            _loc2_++;
         }
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendPassSweep(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5575);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

