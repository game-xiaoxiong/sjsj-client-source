package net.protocol.beastRace
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.BeastRace.BeastRaceControl;
   import net.Gateway;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public final class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.beastRace.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(28814,receiveBeastRaceInfo);
         Gateway.register(28817,receiveBeastRewardBox);
         Gateway.register(28816,receiveBeastRaceRewardInfo);
         Gateway.register(28819,receiveBeastRaceStageInfo);
         Gateway.register(28821,receiveBeastRankInfo);
      }
      
      public static function receiveBeastRaceInfo(param1:ByteArray) : void
      {
         BeastRaceControl.getInstance().totalCount = param1.readInt();
         BeastRaceControl.getInstance().winRate = param1.readInt();
         BeastRaceControl.getInstance().dropCount = param1.readInt();
         BeastRaceControl.getInstance().cdTime = param1.readInt();
         BeastRaceControl.getInstance().updatePanelData();
      }
      
      public static function receiveBeastRewardBox(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = param1.readInt();
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.readInt();
            BeastRaceControl.getInstance().setRewardBox(_loc2_);
            _loc4_++;
         }
      }
      
      public static function receiveBeastRaceRewardInfo(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInt();
         BeastRaceControl.getInstance().normalRewardStatusList = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            BeastRaceControl.getInstance().normalRewardStatusList.push(param1.readInt());
            _loc3_++;
         }
         BeastRaceControl.getInstance().updateNormalRewardStatus();
      }
      
      public static function receiveBeastRaceStageInfo(param1:ByteArray) : void
      {
         BeastRaceControl.getInstance().stage = param1.readInt();
         BeastRaceControl.getInstance().stageType = param1.readInt();
         BeastRaceControl.getInstance().myTitle = param1.readInt();
         BeastRaceControl.getInstance().myScore = param1.readInt();
         BeastRaceControl.getInstance().updatePanelData();
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "score":BeastRaceControl.getInstance().myScore,
            "stage":BeastRaceControl.getInstance().stage,
            "title":BeastRaceControl.getInstance().myTitle,
            "stageType":BeastRaceControl.getInstance().stageType
         });
         ReportLogUtils.send(_loc2_,"beastRaceScore");
      }
      
      public static function receiveBeastRankInfo(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:String = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = param1.readInt();
         BeastRaceControl.getInstance().rankList = [];
         BeastRaceControl.getInstance().myRank = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc3_ = param1.readUTF();
            _loc6_ = param1.readInt();
            _loc8_ = param1.readInt();
            if(_loc7_ == GameData.me.id)
            {
               BeastRaceControl.getInstance().myRank = _loc5_;
            }
            BeastRaceControl.getInstance().rankList.push([_loc5_,_loc7_,_loc3_,_loc6_,_loc8_]);
            _loc4_++;
         }
         BeastRaceControl.getInstance().updateRankData();
      }
   }
}

