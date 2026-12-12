package net.protocol.conquer
{
   import control.conquer.ConquerControl;
   import control.pass.PassControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import net.Gateway;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5424,onSelectSoul);
         Gateway.register(5430,onConquerKillOne);
         Gateway.register(5433,onTimeOutTeleport);
         Gateway.register(5434,onGetResult);
         Gateway.register(5436,onGetRequestConquerReward);
         Gateway.register(5442,onGetConquerEvaluate);
         Gateway.register(5444,onGetMonsterNum);
      }
      
      public static function onSelectSoul(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         trace("收到选择将领的消息，结果为:[",_loc2_,"]");
         ConquerControl.getInstance().receiveSelectSoulResult(_loc2_);
      }
      
      public static function onConquerKillOne(param1:ByteArray) : void
      {
         ConquerControl.getInstance().onKillOne();
      }
      
      public static function onLeaveConquer() : void
      {
      }
      
      public static function onTimeOutTeleport(param1:ByteArray) : void
      {
         trace("收到了过关斩将时间到自动选关卡的协议");
         ConquerControl.getInstance().receiveTimeOut();
      }
      
      public static function onGetResult(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc2_:int = param1.readByte();
         if(_loc2_ == 0)
         {
         }
         var _loc6_:int = param1.readByte();
         var _loc3_:Vector.<PropBaseData> = new Vector.<PropBaseData>();
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc4_ = int(param1.readUnsignedInt());
            _loc9_ = int(param1.readUnsignedInt());
            _loc5_ = GameData.g_propList.getProp(_loc4_);
            if(_loc5_ == null)
            {
               _loc8_ = "net.protocol.pass.CallbackReceiver2";
            }
            else
            {
               if(_loc5_.ItemKind2 == 16)
               {
                  _loc5_.soulBallLv = 1;
                  _loc5_.soulBallQuality = _loc9_;
               }
               else
               {
                  _loc5_.curHeapNum = _loc9_;
               }
               _loc3_.push(_loc5_);
            }
            _loc7_++;
         }
         ConquerControl.getInstance().onGetReward(_loc3_,_loc2_);
         PassControl.getInstance().isSuccess = true;
      }
      
      public static function onGetRequestConquerReward(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         if(_loc2_ == 1)
         {
            trace("服务器告诉客户端到了翻牌时间了，客户端直接翻牌");
            ConquerControl.getInstance().onServerRequestReward();
         }
         else
         {
            trace("过关斩将服务器返回客户端确认翻牌的协议");
         }
      }
      
      public static function onGetConquerEvaluate(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc12_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc11_:int = param1.readInt();
         var _loc13_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc14_:int = param1.readInt();
         ConquerControl.getInstance().getEvaluateData(_loc2_,_loc7_,_loc12_,_loc3_,_loc5_,_loc4_,_loc6_,_loc10_,_loc9_,_loc11_,_loc13_,_loc8_,_loc14_);
      }
      
      public static function onGetMonsterNum(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         PassControl.getInstance().follow.curSceneBoss = _loc3_;
         PassControl.getInstance().follow.curSceneMonster = _loc2_;
         trace("服务器发过来怪物数量:boss[" + _loc3_ + "]monster[" + _loc2_ + "]并重置杀敌数");
      }
   }
}

