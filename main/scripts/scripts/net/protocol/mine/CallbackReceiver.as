package net.protocol.mine
{
   import control.player.RoleDropItemControl;
   import data.SceneDropItemData;
   import flash.utils.ByteArray;
   import net.Gateway;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "net.protocol.mine.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(808,allMine);
         Gateway.register(1794,mineEnterAoi);
         Gateway.register(809,mineLeaveAoi);
         Gateway.register(1799,mineUpdate);
      }
      
      private static function mineUpdate(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:uint = param1.readUnsignedInt();
      }
      
      private static function mineLeaveAoi(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         RoleDropItemControl.getInstance().removeDropItem(_loc2_);
      }
      
      private static function mineEnterAoi(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc4_:int = int(param1.readUnsignedInt());
         var _loc6_:int = int(param1.readUnsignedInt());
         var _loc7_:int = int(param1.readUnsignedInt());
         var _loc5_:int = int(param1.readUnsignedInt());
         var _loc2_:SceneDropItemData = new SceneDropItemData();
         _loc2_.id = _loc3_;
         _loc2_.x = _loc4_;
         _loc2_.y = _loc6_;
         _loc2_.h = 0;
         _loc2_.isDead = false;
         _loc2_.actId = 1001;
         _loc2_.itemId = _loc7_;
         _loc2_.state = 1;
         RoleDropItemControl.getInstance().addDropItem(_loc2_);
      }
      
      private static function allMine(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:SceneDropItemData = null;
         var _loc4_:int = int(param1.readUnsignedByte());
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _loc5_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc3_ = param1.readInt();
            _loc2_ = new SceneDropItemData();
            _loc2_.id = _loc5_;
            _loc2_.x = _loc6_;
            _loc2_.y = _loc8_;
            _loc2_.h = 0;
            _loc2_.isDead = false;
            _loc2_.actId = 1001;
            _loc2_.itemId = _loc9_;
            _loc2_.state = 1;
            _loc2_.curCount = _loc3_;
            RoleDropItemControl.getInstance().addDropItem(_loc2_);
            _loc7_++;
         }
      }
   }
}

