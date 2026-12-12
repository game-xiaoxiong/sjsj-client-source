package func.sportGameThird.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class SportSend
   {
      
      public function SportSend()
      {
         super();
      }
      
      public static function requestNationReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30251);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSelfScore() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30215);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestNationScore() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30216);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGlobalCount() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30236);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTorchInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30212);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTorchReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30213);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestToGetTorch() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30214);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetAttendReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30209);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSportsAttendInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30208);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSportsAttendSelctCard(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30329);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSportBuy(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30331);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestHeroRank(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30333);
         _loc2_.writeShort(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_chest_pass_enter() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5554);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_chest_pass_pick(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5556);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function request_get_sports_coin(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30263);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestNationCompensateData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8781);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSoulStarData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30266);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestNationCompensateGet(param1:Array) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8783);
         for each(var _loc3_:int in param1)
         {
            _loc2_.writeUnsignedInt(_loc3_);
         }
         SendData.sendGameData(_loc2_);
      }
      
      public static function voteSoulStar(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30268);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function setCurPassTitle(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5537);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getGlobalNationTitle() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30270);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getGlobalSportsTitle() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30272);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getRewardData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30247);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestStep() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30274);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRank(param1:String = "YECHA_EXCHANGE") : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30276);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getSpyBaseData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30292);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getSpyPositionData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30294);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getSpyRankData(param1:int = 1) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30296);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

