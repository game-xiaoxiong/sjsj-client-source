package data
{
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.utils.ByteArray;
   import net.Gateway;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class ItemMonitorDataCallback
   {
      
      public function ItemMonitorDataCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8836,ItemMonitorData);
         Gateway.register(8904,totaolMonitorData);
         Gateway.register(8903,PKKINGsuspectList);
         Gateway.register(8910,getActivityData);
         Gateway.register(9240,getChargeLOgData);
      }
      
      public static function ItemMonitorData(param1:ByteArray) : void
      {
         var _loc6_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc3_:String = param1.readUTF();
         var _loc4_:int = param1.readInt();
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "uid":GameData.me.id,
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "_type":(_loc6_ > 0 ? "消耗" : "获取"),
            "item_id":_loc5_,
            "item_num":_loc8_,
            "SoulQuality":_loc7_,
            "Desc":_loc3_,
            "remain":_loc4_
         });
         ReportLogUtils.send(_loc2_,"ItemMonitorData");
      }
      
      public static function totaolMonitorData(param1:ByteArray) : void
      {
         var _loc6_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc11_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc3_:String = param1.readUTF();
         var _loc12_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc10_:String = "";
         var _loc4_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(_loc4_)
         {
            _loc10_ = _loc4_.ball.itemId + "|" + _loc4_.ball.name + "|" + _loc4_.ball.soulBallLv;
         }
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "uid":GameData.me.id,
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "_type":(_loc6_ > 0 ? "消耗" : "获取"),
            "item_id":_loc5_,
            "item_num":_loc11_,
            "SoulQuality":_loc7_,
            "Desc":_loc3_,
            "item_allNum":_loc12_,
            "item_costNum":_loc8_,
            "CostGold":_loc9_,
            "soul_item":_loc10_
         });
         ReportLogUtils.send(_loc2_,"TotaolMonitorData");
      }
      
      public static function PKKINGsuspectList(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc2_:String = param1.readUTF();
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "uid":GameData.me.id,
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "_type":_loc4_,
            "SeverTime":_loc5_,
            "suspectList":_loc2_
         });
         ReportLogUtils.send(_loc3_,"PKKINGsuspectList");
      }
      
      public static function getActivityData(param1:ByteArray) : void
      {
         var _loc4_:String = param1.readUTF();
         var _loc2_:String = param1.readUTF();
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "uid":GameData.me.id,
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "activiry_key":_loc4_,
            "Desc":_loc2_
         });
         ReportLogUtils.send(_loc3_,"GetActivityData");
      }
      
      public static function getChargeLOgData(param1:ByteArray) : void
      {
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "uid":GameData.me.id,
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "moeny":_loc5_,
            "dayMoney":_loc4_,
            "activityMoney":_loc3_
         });
         ReportLogUtils.send(_loc2_,"chargeLOgData");
      }
   }
}

