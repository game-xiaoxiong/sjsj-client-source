package net.protocol.dragonboat
{
   import data.GameData;
   import flash.utils.ByteArray;
   import func.dragonBoat.typingGame.DragonBoatController;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class DragonBoatCallback
   {
      
      public function DragonBoatCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8556,onReceiverData);
         Gateway.register(8560,getSetRewardRes);
         Gateway.register(8558,getRewardRes);
         Gateway.register(5575,getDragonMatchInfo);
         Gateway.register(5577,getExitMatch);
         Gateway.register(5579,getDragonSync);
         Gateway.register(5580,getDragonTimer);
         Gateway.register(5581,getDragonResult);
      }
      
      private static function getDragonTimer(param1:ByteArray) : void
      {
         DragonBoatController.instance.showDragonBoatTimer();
      }
      
      private static function getDragonResult(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:String = null;
         var _loc3_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc4_ = param1.readUTF();
            if(_loc2_ == GameData.me.id)
            {
               DragonBoatController.instance.myRank = _loc6_;
            }
            _loc5_++;
         }
         DragonBoatController.instance.endGame();
      }
      
      private static function getDragonMatchInfo(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:String = null;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               DragonBoatController.instance.raceMemberList = [];
               _loc4_ = param1.readInt();
               _loc7_ = 0;
               while(_loc7_ < _loc4_)
               {
                  _loc3_ = param1.readInt();
                  _loc5_ = param1.readUTF();
                  _loc8_ = param1.readInt();
                  _loc6_ = param1.readInt();
                  if(_loc3_ == GameData.me.id)
                  {
                     DragonBoatController.instance.myRaceIndex = _loc6_;
                  }
                  DragonBoatController.instance.raceMemberList[_loc6_ - 1] = [_loc3_.toString(),_loc5_,_loc8_.toString(),"0"];
                  _loc7_++;
               }
               DragonBoatController.instance.matchSuccess(true);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("今日次数已用完");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("活动未开始");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("匹配超时");
         }
      }
      
      private static function getExitMatch(param1:ByteArray) : void
      {
         DragonBoatController.instance.matchSuccess();
      }
      
      private static function getDragonSync(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         if(DragonBoatController.instance.raceMemberList[_loc2_ - 1])
         {
            DragonBoatController.instance.raceMemberList[_loc2_ - 1][3] = _loc3_.toString();
            DragonBoatController.instance.syncDragonBoat(_loc2_);
         }
      }
      
      private static function onReceiverData(param1:ByteArray) : void
      {
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         DragonBoatController.instance.setDragonBoatData(_loc5_,_loc4_,_loc3_,_loc6_,_loc2_);
      }
      
      private static function getSetRewardRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_.toString())
         {
            case "-2":
               PromptControl.getInstance().autoDestroyText("没这个名次哦");
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("今天已经领奖过了");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("背包满了，请整理背包后再来领取");
               break;
            case "0":
               PromptControl.getInstance().autoDestroyText("领取成功");
         }
      }
      
      private static function getRewardRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_.toString())
         {
            case "-2":
               PromptControl.getInstance().autoDestroyText("没这个名次哦");
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("今天已经领奖过了");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("背包满了，请整理背包后再来领取");
               break;
            case "0":
               PromptControl.getInstance().autoDestroyText("领取成功");
         }
      }
   }
}

