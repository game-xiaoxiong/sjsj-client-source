package net
{
   import cfg.staticCFG;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import myconsole.MsgTracker;
   import signal.NetData;
   import signal.SignalManager;
   import utils.ByteArrayUtilsForRead;
   
   public class AbsGateway
   {
      
      public static var keys:Array = [];
      
      public function AbsGateway()
      {
         super();
      }
      
      public static function register(param1:int, param2:Function) : void
      {
         NetData.register(param1,param2);
      }
      
      public static function Callback(param1:ByteArray) : void
      {
         var _loc2_:int = getTimer();
         var _loc3_:int = int(param1.readUnsignedShort());
         if(Boolean(NetData.g_msgDic[_loc3_]))
         {
            NetData.g_msgDic[_loc3_](param1);
         }
         else
         {
            SignalManager.siLogTrace.dispatch("---------------------------------未处理的协议号：" + _loc3_.toString(16));
         }
         if(staticCFG.debugMode == 0)
         {
            return;
         }
         MsgTracker.OnSendMessage(_loc3_,ByteArrayUtilsForRead.clearReadInfo());
      }
      
      public static function encrypt(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = int(param1.length);
         var _loc5_:int = keys.length - 1;
         while(_loc6_ < _loc4_)
         {
            _loc3_ = int(keys[_loc6_ & _loc5_]);
            _loc2_ = param1[_loc6_] ^ _loc3_;
            param1[_loc6_] = _loc2_ >>> 7 | _loc2_ << 1;
            _loc6_++;
         }
      }
      
      public static function decrypt(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = int(param1.length);
         var _loc5_:int = keys.length - 1;
         while(_loc6_ < _loc4_)
         {
            _loc3_ = int(keys[_loc6_ & _loc5_]);
            _loc2_ = int(param1[_loc6_]);
            _loc2_ = _loc2_ << 7 | _loc2_ >>> 1;
            param1[_loc6_] = _loc2_ ^ _loc3_;
            _loc6_++;
         }
      }
   }
}

