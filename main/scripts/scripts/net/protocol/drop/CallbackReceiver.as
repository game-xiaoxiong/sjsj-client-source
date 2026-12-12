package net.protocol.drop
{
   import control.player.RoleDropItemControl;
   import data.SceneDropItemData;
   import flash.utils.ByteArray;
   import net.Gateway;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "net.protocol.drop.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(776,itemEnterAoi);
         Gateway.register(806,itemLeaveAoi);
      }
      
      private static function itemLeaveAoi(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         RoleDropItemControl.getInstance().removeDropItem(_loc2_);
      }
      
      private static function itemEnterAoi(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc2_:SceneDropItemData = new SceneDropItemData();
         _loc2_.x = _loc5_;
         _loc2_.y = _loc6_;
         _loc2_.h = 0;
         _loc2_.isDead = false;
         _loc2_.id = _loc4_;
         _loc2_.actId = 34;
         _loc2_.itemId = _loc7_;
         RoleDropItemControl.getInstance().addDropItem(_loc2_);
      }
   }
}

