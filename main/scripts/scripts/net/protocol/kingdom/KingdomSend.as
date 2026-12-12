package net.protocol.kingdom
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class KingdomSend
   {
      
      private static const PACKAGE_STR:String = "protocol.kingdom.Send";
      
      private static var g_changeCD:int;
      
      private static const CHANGE_CD:int = 2;
      
      public function KingdomSend()
      {
         super();
      }
      
      public static function requestKingdomDataStatus() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30476);
         SendData.sendGameData(_loc1_);
      }
      
      public static function createUnifyData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30464);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestUpdatePlayerInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30510);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestAllData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30466);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestUpgradeBuilding(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30468);
         _loc3_.writeInt(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestSetProduct(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(30470);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestRetriveProduct(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30472);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestExpeditionId(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30478);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestUnifyDonate(param1:int = 20) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30480);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestChangeBackground(param1:int, param2:int) : void
      {
         if(DateManage.getInstance().checkIsInCD(g_changeCD,2))
         {
            PromptControl.getInstance().autoDestroyText("更换速度太快了");
            return;
         }
         g_changeCD = DateManage.getInstance().getTime().time / 1000;
         PromptControl.getInstance().debugText("申请更换背景卡:" + param2);
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30482);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestDonateMoonCakeStone(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30486);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestMoonCakeData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8317);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestMooncakeExchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30488);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestInvadeData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8339);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestDefeate(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8341);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendExChangPassword(param1:String, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(28928);
         _loc3_.writeUTF(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendExchangeItem(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1146);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function send4399Exchange(param1:int, param2:String, param3:String) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(28930);
         _loc4_.writeUnsignedInt(param1);
         _loc4_.writeUTF(param2);
         _loc4_.writeUTF(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function request_soulball_train_lock_check(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1840);
         _loc3_.writeInt(param1);
         _loc3_.writeUTF(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

