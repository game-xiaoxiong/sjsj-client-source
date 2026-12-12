package net.protocol.room
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import risk.sociaty.RickSociatyNameRequest;
   import utils.ConnectLog;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.room.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestCreatRoom(param1:int, param2:String, param3:String, param4:Function = null) : void
      {
         var createRoom:Function;
         var roomType:int = param1;
         var roomName:String = param2;
         var passWord:String = param3;
         var failCallback:Function = param4;
         trace("请求创建房间type[",roomType,"]roomName[",roomName,"]passWord[",passWord,"]");
         createRoom = function():void
         {
            var _loc1_:ByteArray = BufferFactory.createBufferEx(28672);
            _loc1_.writeUTF(passWord);
            _loc1_.writeInt(roomType);
            _loc1_.writeUTF(roomName);
            SendData.sendGameData(_loc1_);
         };
         if(failCallback == null)
         {
            createRoom();
         }
         else
         {
            RickSociatyNameRequest.checkName(roomName,createRoom,failCallback,true,true);
         }
      }
      
      public static function requestRoomList(param1:int) : void
      {
         trace("请求房间列表type[",param1,"]");
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28674);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestLeaveRoom() : void
      {
         trace("请求离开房间");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28684);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestEnterRoom(param1:int, param2:String, param3:int = 0) : void
      {
         trace("请求加入房间sn[",param1,"]密码[",param2,"]");
         var _loc4_:ByteArray = BufferFactory.createBufferEx(28676);
         _loc4_.writeInt(param1);
         _loc4_.writeUTF(param2);
         _loc4_.writeByte(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestKickPlayer(param1:int) : void
      {
         trace("发送踢出玩家消息playerID[",param1,"]");
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28687);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSetSiteState(param1:int, param2:int) : void
      {
         trace("发送修改位置状态place[",param1,"]state[",param2,"]");
         var _loc3_:ByteArray = BufferFactory.createBufferEx(28694);
         _loc3_.writeByte(param1);
         _loc3_.writeByte(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestChangePlace(param1:int, param2:int = 0) : void
      {
         trace("发送改变自己位置的信息place[",param1,"]");
         var _loc3_:ByteArray = BufferFactory.createBufferEx(28691);
         _loc3_.writeByte(param1);
         _loc3_.writeByte(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestChangeReadyState(param1:int) : void
      {
         trace("发送改变准备状态的协议[",param1,"]");
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28680);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestStartGame() : void
      {
         trace("发送房间开始协议");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28682);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestStart1V1PK() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5934);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestStart1V1Match() : void
      {
         trace("发送1V1房间开始匹配协议");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28696);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestStop1V1Match() : void
      {
         trace("发送停止1V1房间匹配协议");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28702);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendLoadingComplete() : void
      {
         trace("发送自己已经加载完1V1PK资源的协议");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28704);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestStartAdventure() : void
      {
         trace("发送开始远航的消息");
         ConnectLog.getInstance().writeLog("发送开始远航的消息 result");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28720);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestStartSpeedCompete() : void
      {
         trace("发送开始兵贵神速的消息");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28742);
         SendData.sendGameData(_loc1_);
      }
      
      public static function prepareLoad() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5455);
         SendData.sendGameData(_loc1_);
      }
      
      public static function onLoadingResCompleted() : void
      {
         trace("加载完成");
         ConnectLog.getInstance().writeLog("onLoadingResCompleted");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5457);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRoomCount() : void
      {
         trace("请求房间数目");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28752);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestInvitePlayer() : void
      {
         trace("请求邀请玩家列表");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(3397);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestChangeRoom(param1:int) : void
      {
         trace("请求决斗王换频道:",param1);
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28755);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestStartHunter() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5493);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestStartPK2Match() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5915);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestStopPK22Match() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5917);
         SendData.sendGameData(_loc1_);
      }
   }
}

