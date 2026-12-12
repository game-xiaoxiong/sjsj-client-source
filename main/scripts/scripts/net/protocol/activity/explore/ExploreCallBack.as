package net.protocol.activity.explore
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import func.explore.ExploreModule;
   import func.explore.data.ExploreData;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class ExploreCallBack
   {
      
      public function ExploreCallBack()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8329,onReceiveExploreData);
         Gateway.register(8330,onReceiveExploreResult);
      }
      
      private static function onReceiveExploreData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:Vector.<int> = new Vector.<int>();
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_[_loc7_] = _loc4_;
            _loc7_++;
         }
         _loc7_ = 0;
         while(_loc7_ < 15)
         {
            _loc11_[_loc7_] = 1;
            _loc7_++;
         }
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc7_ = 0;
         while(_loc7_ < _loc10_)
         {
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            if(_loc8_ - 1 < 15)
            {
               _loc11_[_loc8_ - 1] = 0;
            }
            _loc7_++;
         }
         ExploreData.getInstance().receiveExploreInfo(_loc9_ + 1,_loc2_,_loc3_,_loc6_,_loc11_);
         ExploreModule.getInstance().update();
      }
      
      private static function onReceiveExploreResult(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc10_:PropBaseData = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc11_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:Array = [];
         var _loc5_:String = "";
         _loc7_ = 0;
         while(_loc7_ < _loc11_)
         {
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_[_loc7_] = [_loc8_,_loc6_];
            _loc10_ = GameData.g_propList.getProp(_loc8_);
            if(_loc10_)
            {
               _loc5_ += "[" + _loc10_.name + "]x" + _loc6_ + "  ";
            }
            _loc7_++;
         }
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            case 3:
               receiveHintResult(_loc9_,_loc3_);
               break;
            case 4:
               ExploreModule.getInstance().receiveExploreResult(_loc9_,_loc3_,_loc4_,_loc5_);
               break;
            case 5:
               receiveTaskResult(_loc9_,_loc3_,_loc4_,_loc5_);
         }
      }
      
      private static function receiveHintResult(param1:int, param2:int) : void
      {
         switch(param1 - -1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("铜币不足，更换失败");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("更换成功！！");
         }
      }
      
      private static function receiveTaskResult(param1:int, param2:int, param3:Array, param4:String) : void
      {
         switch(param1 - -1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取失败");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("领取成功");
               PromptControl.getInstance().autoDestroyText("得到的奖励:" + param4);
         }
      }
   }
}

