package ui.masterApprentice
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class MasterApprenticeSend
   {
      
      public function MasterApprenticeSend()
      {
         super();
      }
      
      public static function requestMasterApprenticeData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9084);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetDeclaration() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9086);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendChangeDeclaration(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9088);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendReleaseDeclaration(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9090);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetTaskList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9092);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetRewardDataState() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9094);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9096);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetMasterList(param1:int = 0) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9098);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendApply(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9100);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestGetApprenticeList(param1:int = 0) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9102);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetApplyList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9104);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendDoApply(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(9106);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestGetExchangeList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9112);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendExchangeReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9108);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendDissolveRelation(param1:int, param2:int, param3:int = 0) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(9110);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendDoGraduation() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9114);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetRelationData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9117);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendRelationSetting(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9119);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestGetMyApplyRelationList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9121);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendRelationApply(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9123);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestGetRelationApplyList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9130);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendHandlerRelationApply(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(9125);
         _loc5_.writeInt(param1);
         _loc5_.writeInt(param2);
         _loc5_.writeInt(param3);
         _loc5_.writeInt(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function sendAddIntimacyItem(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(9127);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendSetPriorMark(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9135);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendRelationRewardData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9139);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetRelationReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9141);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendSetDMsclosed(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(3414);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendGetDMsclosedMenu() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(3416);
         SendData.sendGameData(_loc1_);
      }
   }
}

