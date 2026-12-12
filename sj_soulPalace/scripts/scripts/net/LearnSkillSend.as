package net
{
   import cfg.constCFG;
   import event.SoulPalaceEvent;
   import flash.events.Event;
   import flash.utils.ByteArray;
   import net.protocol.Msg;
   import soulCatch.CatchControl;
   
   public class LearnSkillSend
   {
      
      public static var wineId:int;
      
      public function LearnSkillSend()
      {
         super();
      }
      
      public static function sendSoulLevelUpSkill(param1:int, param2:int, param3:int = 0, param4:int = 0) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(Msg.PT_SOUL_UP_SKILL);
         _loc5_.writeByte(param1);
         _loc5_.writeByte(param2);
         _loc5_.writeInt(param3);
         _loc5_.writeInt(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function sendSkillQuick(param1:int, param2:int, param3:int) : void
      {
         param2 += 3;
         if(param1 > 4 || param1 < 1)
         {
            return;
         }
         if(param2 < 11 || param2 > 16)
         {
            return;
         }
         if(param3 >= 3)
         {
            return;
         }
         var _loc4_:ByteArray = BufferFactory.createBufferEx(Msg.PT_SOUL_SKILL_QUICK);
         _loc4_.writeByte(param1);
         _loc4_.writeByte(param2);
         _loc4_.writeByte(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendGetSoulList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_GET_CATCH_SOULLIST);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendCatchSoul(param1:int, param2:int) : void
      {
         wineId = param2;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(Msg.PT_CATCH_SOUL);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
         CatchControl.getInstance().dispatchEvent(new Event(SoulPalaceEvent.TalkInterrupt));
      }
      
      public static function sendBuyWine(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(Msg.PT_BUY_WINE);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
         CatchControl.getInstance().dispatchEvent(new Event(SoulPalaceEvent.TalkInterrupt));
      }
      
      public static function sendBuyItem(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(Msg.PT_MALL_BUY_ITEM);
         _loc3_.writeInt(constCFG.MALL_ALL);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendTokenSubtract(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(Msg.PT_SEL_SOUL_CATCH);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendFeedSoulId(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(Msg.PT_SOUL_FEED_ID);
         _loc3_.writeByte(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestDrigtBottleData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_DRIFT_BOTTLE_GET_DATA);
         SendData.sendGameData(_loc1_);
      }
   }
}

