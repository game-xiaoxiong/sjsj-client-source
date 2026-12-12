package func.barracks.godCamp.teamRank
{
   import cfg.Global;
   import data.GameData;
   import data.ServerList;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.barracks.data.GodCampMemberData;
   import func.barracks.godCamp.GodCampControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CampRankCallback
   {
      
      public function CampRankCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9075,receiveAuctionPassData);
         Gateway.register(9077,receiveAuctionPassRank);
         Gateway.register(9079,receiveAuctionPassStar);
         Gateway.register(9081,receiveAuctionPassScore);
      }
      
      private static function receiveAuctionPassData(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         CampRankControl.getInstance().passId = _loc4_;
         CampRankControl.getInstance().passStatus = _loc5_;
         CampRankControl.getInstance().challengeCount = _loc2_;
         CampRankControl.getInstance().campValue = _loc3_;
         CampRankControl.getInstance().myValue = _loc6_;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("UPDATE_AUCTION_PASS_DATA"));
      }
      
      private static function receiveAuctionPassRank(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInt();
         CampRankControl.getInstance().rankList = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            CampRankControl.getInstance().rankList.push([param1.readInt(),param1.readInt(),param1.readUTF(),param1.readInt()]);
            _loc3_++;
         }
         CampRankControl.getInstance().updatePassRank();
      }
      
      private static function receiveAuctionPassStar(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInt();
         CampRankControl.getInstance().starList = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            CampRankControl.getInstance().starList.push([param1.readInt(),param1.readInt(),param1.readUTF(),param1.readInt()]);
            _loc3_++;
         }
         CampRankControl.getInstance().updatePassStar();
      }
      
      private static function receiveAuctionPassScore(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         CampRankControl.getInstance().campValue = _loc2_;
         CampRankControl.getInstance().updatePassScore();
      }
      
      private static function reportCampValue() : void
      {
         var _loc1_:Array = null;
         var _loc2_:GodCampMemberData = GodCampControl.getInstance().godCampFuncData.myMemberData;
         if(_loc2_)
         {
            _loc1_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "passId":CampRankControl.getInstance().passId,
               "value":CampRankControl.getInstance().campValue,
               "campId":_loc2_.godCampId
            });
            ReportLogUtils.send(_loc1_,"campPassValue");
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

