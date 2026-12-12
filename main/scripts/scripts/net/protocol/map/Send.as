package net.protocol.map
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.obstacleMonster.ObstacleMonsterController;
   import control.pass.PassControl;
   import control.pass.normalPass.NormalPassData;
   import control.practiceTower.PracticeTowerControl;
   import control.room.RoomControl;
   import data.LogOnData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import net.protocol.pass.Send;
   import render.sceneEffect.DoubleHitEffect;
   import ui.log.LogManager;
   import ui.movetostop.MoveToStopControll;
   import ui.newTower.NewTowerControl;
   import utils.ByteArrayUtils;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.map.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function ntfRequestTeleport(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(771);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function worldMapSwitchCity(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(796);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function joinCity(param1:int, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.endian = "bigEndian";
         ByteArrayUtils.writeMETHOD(_loc3_,12289);
         ByteArrayUtils.writeNum(_loc3_,LogOnData.roleLogonKey.length);
         while(_loc4_ < LogOnData.roleLogonKey.length)
         {
            _loc3_.writeByte(LogOnData.roleLogonKey[_loc4_]);
            _loc4_++;
         }
         SendData.sendGameData(_loc3_);
         LogManager.logTrace("protocol.map.Send","joinCity:登录城市消息:",LogOnData.roleLogonKey);
      }
      
      public static function requestArea(param1:int) : void
      {
         ntfRequestTeleport(param1);
      }
      
      public static function joinArea(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(13057);
         ByteArrayUtils.writeAreaID(_loc2_,param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function leaveInstance(param1:int = 0) : void
      {
         var _loc2_:int = 0;
         if(staticCFG.currentFightArea == 4 || staticCFG.currentFightArea == 10)
         {
            _loc2_ = DoubleHitEffect.getInstance().maxHitNum;
            net.protocol.pass.Send.sendHitNum(_loc2_);
         }
         ObstacleMonsterController.getInstance().requestReward(true);
         trace("发送连击数:",_loc2_);
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5392);
         trace("请求离开副本！！！");
         _loc3_.writeByte(param1);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("REQUEST_LEAVE_PASS"));
         SendData.sendGameData(_loc3_);
         MoveToStopControll.instance.isMoveToStopPass = false;
      }
      
      public static function activeInstanceArea(param1:int = 0) : void
      {
         if(NormalPassData.memberCount > 1)
         {
            if(RoomControl.getInstance().nowIsInRoom)
            {
               if(!RoomControl.getInstance().isRoomOwner && !PracticeTowerControl.getInstance().checkCanEnterNotLeader())
               {
                  return;
               }
            }
         }
         if(PassControl.getInstance().isSendNextPass)
         {
            return;
         }
         PassControl.getInstance().isSendNextPass = true;
         if(param1 > 60100 && param1 <= 60100 + 70)
         {
            NewTowerControl.getInstance().beforeEnterNextScene(param1);
         }
         else
         {
            requestNextScene(param1);
         }
         LogManager.logTrace("protocol.map.Send","请求进入副本下一个区域：");
      }
      
      public static function requestNextScene(param1:int = 0) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5380);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function readyInstance() : void
      {
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.endian = "bigEndian";
         ByteArrayUtils.writeMETHOD(_loc1_,13059);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendEndGameSelf() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(834);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendHandCreditDeduct(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5742);
         _loc2_.writeInt(param1.length);
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_.writeInt(param1[_loc3_]);
            _loc3_++;
         }
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGetCreditData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5740);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendNewYearGreeting() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8993);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendRedPacketPick(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8996);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

