package net.protocol.logon
{
   import com.unicom.UnicomRateCount;
   import control.DelayManage;
   import control.data.DataBackpackControl;
   import control.net.NetLoginControl;
   import control.ui.UILoginControl;
   import data.LogOnData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import net.protocol.goods.Send;
   import net.protocol.soul.Send;
   import ui.log.LogManager;
   import utils.ByteArrayUtils;
   import utils.easing.TweenUtil;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.logon.Send";
      
      public static var sign:String = "";
      
      public static var timestamp:int;
      
      public function Send()
      {
         super();
      }
      
      public static function loginPlatform(param1:String) : void
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.endian = "bigEndian";
         ByteArrayUtils.writeMETHOD(_loc2_,8200);
         ByteArrayUtils.writeName(_loc2_,param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function forceLoginPlatform(param1:String) : void
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.endian = "bigEndian";
         ByteArrayUtils.writeMETHOD(_loc2_,8204);
         ByteArrayUtils.writeName(_loc2_,param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function logonServer(param1:String, param2:String) : void
      {
         UnicomRateCount.GetInstance().SetTimerToSendError(312,ServerList.gameIp,ServerList.gamePort);
         var _loc4_:ByteArray = BufferFactory.createBufferEx(523);
         _loc4_.writeUTF(param1);
         _loc4_.writeUTF(ServerList.gameserToken);
         SendData.sendGameData(_loc4_);
         LogManager.logTrace("protocol.logon.Send"," Login：帐号、密码请求服务器：" + param1,ServerList.gameserToken);
         var _loc3_:Date = new Date();
         trace("+++++++++++++++++++++++++++++++++++");
         trace(_loc3_.getTime());
      }
      
      public static function logonServerRconnnect(param1:String, param2:String) : void
      {
         UnicomRateCount.GetInstance().SetTimerToSendError(312,ServerList.gameIp,ServerList.gamePort);
         var _loc3_:ByteArray = BufferFactory.createBufferEx(537);
         _loc3_.writeUTF(param1);
         _loc3_.writeUTF(ServerList.gameserToken);
         _loc3_.writeUnsignedInt(ServerList.keyReconnect);
         _loc3_.writeUTF(LogOnData.reconnectToken);
         SendData.sendGameData(_loc3_);
      }
      
      public static function joinGame(param1:Boolean = true) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(266);
         SendData.sendGameData(_loc2_);
         LogManager.logTrace("protocol.logon.Send","Login：joinGame");
         if(param1)
         {
            requestGoods();
         }
      }
      
      private static function requestGoods(param1:Object = null) : void
      {
         net.protocol.goods.Send.requestGoodsInfo();
         TweenUtil.tweenTo(null,0.6,{"onComplete":requestBag});
      }
      
      private static function requestBag(param1:Object) : void
      {
         DataBackpackControl.getInstance().addFirstGetInfoListener();
         net.protocol.goods.Send.getGoodsInfo(1);
         TweenUtil.tweenTo(null,0.2,{"onComplete":requestBagEquip});
      }
      
      private static function requestBagEquip(param1:Object) : void
      {
         net.protocol.goods.Send.getGoodsInfo(2);
         TweenUtil.tweenTo(null,0.2,{"onComplete":requestFashion});
      }
      
      private static function requestFashion(param1:Object) : void
      {
         net.protocol.goods.Send.getGoodsInfo(5);
         DelayManage.getInstance().doDelay(2000,requestTreasure);
      }
      
      private static function requestTreasure() : void
      {
         net.protocol.goods.Send.getGoodsInfo(6);
         DelayManage.getInstance().doDelay(2000,net.protocol.soul.Send.sendSoulTreasureLogin);
      }
      
      public static function forceLoginServer(param1:String, param2:String) : void
      {
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.endian = "bigEndian";
         ByteArrayUtils.writeMETHOD(_loc3_,8203);
         ByteArrayUtils.writeName(_loc3_,param1);
         ByteArrayUtils.writePassword(_loc3_,param2);
         SendData.sendGameData(_loc3_);
         LogManager.logTrace("protocol.logon.Send"," 请求强制登录：",param1,param2);
      }
      
      public static function roleList() : void
      {
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.endian = "bigEndian";
         ByteArrayUtils.writeMETHOD(_loc1_,8202);
         SendData.sendGameData(_loc1_);
         LogManager.logTrace("protocol.logon.Send"," Login：请求角色列表");
      }
      
      public static function roleLogon(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.endian = "bigEndian";
         ByteArrayUtils.writeMETHOD(_loc3_,8193);
         ByteArrayUtils.writeID(_loc3_,param1);
         SendData.sendGameData(_loc3_);
         LogManager.logTrace("protocol.logon.Send"," Login：选择角色登录游戏请求服务器：" + param1,param2);
      }
      
      public static function sendRoleCreate(param1:String, param2:String, param3:int) : void
      {
         UnicomRateCount.GetInstance().SetTimerToSendError(212,"",0,3000);
         var _loc4_:ByteArray = BufferFactory.createBufferEx(259);
         _loc4_.writeByte(param3);
         ByteArrayUtils.writeName(_loc4_,param1);
         ByteArrayUtils.writeName(_loc4_,param2);
         SendData.sendLoginData(_loc4_);
         LogManager.logTrace("protocol.logon.Send"," Login：请求创建玩家：",param1,param2,param3);
      }
      
      public static function sendGustLogin() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(285);
         SendData.sendLoginData(_loc1_);
      }
      
      public static function sendPing() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(36874);
         SendData.sendLoginData(_loc1_);
      }
      
      public static function sendSelectSvr(param1:String, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = null;
         trace("选择线路" + param3 + "：" + param1 + ":" + param2);
         if(UILoginControl.getInstance().changeLineInGame)
         {
            _loc4_ = BufferFactory.createBufferEx(291);
            _loc4_.writeUnsignedInt(ServerList.lineId);
            trace(ServerList.lineId);
            SendData.sendGameData(_loc4_);
         }
         else
         {
            _loc4_ = BufferFactory.createBufferEx(521);
            _loc4_.writeUTF(param1);
            _loc4_.writeInt(param2);
            _loc4_.writeInt(param3);
            UnicomRateCount.GetInstance().SetTimerToSendError(213);
            SendData.sendLoginData(_loc4_);
         }
         NetLoginControl.getInstance().stopPingWhenSelectServer();
         NetLoginControl.getInstance().pingStep();
      }
      
      public static function roleDel(param1:String, param2:String) : void
      {
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.endian = "bigEndian";
         ByteArrayUtils.writeMETHOD(_loc3_,8211);
         ByteArrayUtils.writeName(_loc3_,param1);
         ByteArrayUtils.writeName(_loc3_,param2);
         SendData.sendGameData(_loc3_);
         LogManager.logTrace("protocol.logon.Send"," Login：请求删除玩家：",param1,param2);
      }
      
      public static function idle() : void
      {
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.endian = "bigEndian";
         ByteArrayUtils.writeMETHOD(_loc1_,8212);
         SendData.sendGameData(_loc1_);
         LogManager.logTrace("protocol.logon.Send"," 检验是否连接...");
      }
      
      public static function sendChangeName(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28807);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendIsBadName(param1:int, param2:int, param3:int = 0) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(28809);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         _loc4_.writeInt(timestamp);
         _loc4_.writeUTF(sign);
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendCheckRiskName(param1:int, param2:Array, param3:int = 0) : void
      {
         var _loc4_:Object = null;
         var _loc7_:int = 0;
         var _loc6_:ByteArray = BufferFactory.createBufferEx(28811);
         var _loc5_:int = int(param2.length);
         _loc6_.writeInt(_loc5_);
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc4_ = param2[_loc7_];
            _loc6_.writeByte(param1);
            _loc6_.writeInt(_loc4_.id);
            _loc6_.writeUTF(_loc4_.name);
            _loc6_.writeInt(param3);
            _loc7_++;
         }
         SendData.sendGameData(_loc6_);
      }
      
      public static function sendSaveSceneMode(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8955);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
         trace("++++++++++++++++send _mode = " + param1);
      }
      
      public static function sendBindRewardMsg() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9023);
         SendData.sendGameData(_loc1_);
      }
   }
}

