package net.hunterSoul
{
   import cfg.Global;
   import data.hunterSoul.HunterDataModel;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import net.AbsGateway;
   import net.protocol.Msg;
   
   public class HunterCallBack
   {
      
      public function HunterCallBack()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         AbsGateway.register(Msg.ST_GET_HUNTER_RES,updateHunterRes);
         AbsGateway.register(Msg.ST_ENTER_HUNTER,onEnterFail);
         AbsGateway.register(Msg.ST_SEL_HUNTER,onSelHunter);
      }
      
      public static function updateHunterRes(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = param1.readInt();
         var _loc4_:Dictionary = new Dictionary();
         var _loc5_:Dictionary = new Dictionary();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc6_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc4_[_loc6_] = _loc7_;
            _loc5_[_loc6_] = _loc8_;
            _loc3_++;
         }
         HunterDataModel.getInstance().updateHunterRes(_loc4_,_loc5_);
         sj_hunterSoul.getInstance().resetHunterRes();
      }
      
      public static function onSelHunter(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         sj_hunterSoul.getInstance().selectSoul(_loc2_);
      }
      
      public static function onEnterFail(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.HUNTER_SOUL_ENTER_FAIL,[_loc2_]));
      }
   }
}

