package net.protocol.conquer
{
   import control.conquer.ConquerControl;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import net.protocol.map.Send;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.conquer.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendSelectSoul(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5423);
         _loc3_.writeInt(param1);
         SendData.sendGameData(_loc3_);
         trace("请求选择过关斩将关卡：",param1);
      }
      
      public static function sendEnterConquer(param1:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5427);
         var _loc2_:int = ConquerControl.getInstance().config.getOneConquerPassBYidAndType(1,param1).passID;
         _loc3_.writeInt(_loc2_);
         trace("请求进入Conquer:msg[",5427,"]sceneId[",_loc2_,"]");
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendExitConquer() : void
      {
         trace("请求离开Conquer");
         net.protocol.map.Send.leaveInstance();
      }
      
      public static function sendGetReward() : void
      {
         trace("请求领取ConquerReward[",5435,"]");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5435);
         SendData.sendGameData(_loc1_);
      }
   }
}

