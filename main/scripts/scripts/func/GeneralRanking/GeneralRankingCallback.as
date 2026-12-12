package func.GeneralRanking
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.sportGameThird.SportGameThirdControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class GeneralRankingCallback
   {
      
      public function GeneralRankingCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30277,receiveRankData);
         Gateway.register(8866,receiveReward);
         Gateway.register(28836,receivePKRaceRank);
      }
      
      private static function receivePKRaceRank(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_.push([param1.readInt(),param1.readUTF(),param1.readInt(),param1.readInt(),param1.readInt()]);
            _loc4_++;
         }
         GeneralRankingControl.getInstance().updatePKRaceRank(_loc2_);
      }
      
      private static function receiveRankData(param1:ByteArray) : void
      {
         var _loc10_:String = null;
         var _loc8_:int = 0;
         var _loc6_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc9_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            _loc6_ = [];
            _loc4_ = param1.readInt();
            _loc5_ = param1.readUTF();
            _loc3_ = param1.readInt();
            _loc6_.push(_loc4_,_loc5_,_loc3_);
            _loc2_.push(_loc6_);
            _loc10_ = "play_id" + _loc4_ + ",rank_name" + _loc5_ + ",rank_score" + _loc3_ + "|";
            _loc8_++;
         }
         if(_loc9_ == "YECHA_EXCHANGE")
         {
            SportGameThirdControl.getInstance().nowRank = _loc2_;
            SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":6});
         }
         else
         {
            GeneralRankingControl.getInstance().nowRank = _loc2_;
            GeneralRankingControl.getInstance().update();
            GeneralRankingControl.getInstance().upTwodate();
         }
      }
      
      private static function arrayToString(param1:Array) : String
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(param1.length <= 0)
         {
            return "";
         }
         var _loc4_:String = "";
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = 0;
            while(_loc3_ < 3)
            {
               _loc4_ += param1[_loc2_][_loc3_] + ";";
               _loc3_++;
            }
            _loc4_ += "|";
            _loc2_++;
         }
         return _loc4_;
      }
      
      private static function receiveReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int;
         switch(_loc4_ = int(ByteArrayUtilsForRead.readShort(param1)))
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "RewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveXiayizhiReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("侠义值未达到要求");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领奖");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
   }
}

