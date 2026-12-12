package newFunc.auction
{
   import cfg.Global;
   import data.GameData;
   import data.ServerList;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import flash.utils.setTimeout;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class AuctionCallback
   {
      
      public function AuctionCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9060,receiveAuctionStatusInfo);
         Gateway.register(9062,receiveAuctionGoodsListInfo);
         Gateway.register(9064,receiveAuctionGoodsPrice);
         Gateway.register(9066,receiveMyAuctionList);
         Gateway.register(9068,receiveShareList);
         Gateway.register(9070,receiveShareMoneyReward);
         Gateway.register(9072,receiveAuctionList);
         Gateway.register(9073,receiveAuctionGoodsUpdate);
         Gateway.register(9082,receiveAuctionSuccessData);
         Gateway.register(9083,receiveAuctionPassScoreData);
      }
      
      private static function receiveAuctionPassScoreData(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "campId":_loc4_,
            "passId":_loc2_,
            "score":_loc6_,
            "campScore":_loc5_
         });
         ReportLogUtils.send(_loc3_,"auctionPassScore");
      }
      
      private static function receiveAuctionSuccessData(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc4_:String = param1.readUTF();
         var _loc11_:String = "";
         var _loc5_:int = 0;
         var _loc9_:String = "竞拍";
         if(_loc3_ == 1)
         {
            _loc9_ = "一口价";
         }
         var _loc10_:String = "世界竞拍";
         if(_loc8_ == 1)
         {
            _loc10_ = "军营竞拍";
         }
         var _loc12_:AuctionGoodsXmlData = AuctionControl.getInstance().auctionGoodsDic.getValue(_loc6_);
         if(_loc12_)
         {
            _loc11_ = _loc12_.name;
            _loc5_ = _loc12_.itemCount;
         }
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "action":_loc9_,
            "type":_loc10_,
            "price":_loc7_,
            "goodsId":_loc6_,
            "goodsName":_loc11_,
            "itemCount":_loc5_,
            "specId":_loc4_
         });
         ReportLogUtils.send(_loc2_,"auctionGoodsSuccess");
      }
      
      private static function receiveAuctionStatusInfo(param1:ByteArray) : void
      {
         var recvBuf:ByteArray = param1;
         var _status:int = recvBuf.readInt();
         var _worldStatus:int = recvBuf.readInt();
         var _campStatus:int = recvBuf.readInt();
         if(AuctionControl.getInstance().isAuction && _status == 0)
         {
            setTimeout(function():void
            {
               AuctionSend.requestShareDataList();
            },300000);
         }
         AuctionControl.getInstance().isAuction = _status > 0;
         AuctionControl.getInstance().isWorldAuction = _worldStatus > 0;
         AuctionControl.getInstance().isCampAuction = _campStatus > 0;
         AuctionControl.getInstance().updateAuctionStatus();
         AuctionControl.getInstance().showAuctionMainIcon();
      }
      
      private static function receiveAuctionGoodsListInfo(param1:ByteArray) : void
      {
         var _loc2_:AuctionData = null;
         var _loc5_:int = 0;
         var _loc6_:int = int(param1.length);
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         if(_loc4_ == 1)
         {
            AuctionControl.getInstance().auctionGoodsList = [];
         }
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = new AuctionData();
            _loc2_.initData(param1);
            AuctionControl.getInstance().auctionGoodsList.push(_loc2_);
            _loc5_++;
         }
         AuctionControl.getInstance().refreshGoodsList();
      }
      
      private static function receiveAuctionGoodsPrice(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc7_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         switch(_loc7_)
         {
            case 0:
               prompt("竞拍成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "_type":_loc5_,
                  "price":_loc4_,
                  "onePrice":_loc6_,
                  "goodsId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"auctionGoodsPrice");
               AuctionControl.getInstance().refreshMyAuctionRecord();
               break;
            case 1:
               prompt("银两不足");
               break;
            case 2:
               prompt("竞拍未开始");
               break;
            case 3:
               prompt("货物不存在");
               break;
            case 4:
               prompt("货物已出售");
               break;
            default:
               prompt("竞拍失败" + _loc7_);
         }
      }
      
      private static function receiveMyAuctionList(param1:ByteArray) : void
      {
         var _loc2_:AuctionDetailData = null;
         var _loc4_:int = 0;
         var _loc3_:int = param1.readInt();
         AuctionControl.getInstance().myAuctionList = [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = new AuctionDetailData();
            _loc2_.initData(param1);
            AuctionControl.getInstance().myAuctionList.push(_loc2_);
            _loc4_++;
         }
         AuctionControl.getInstance().updateMyAuctionList();
      }
      
      private static function receiveShareList(param1:ByteArray) : void
      {
         var _loc2_:ShareMoneyData = null;
         var _loc4_:int = 0;
         var _loc3_:int = param1.readInt();
         AuctionControl.getInstance().shareList = [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = new ShareMoneyData();
            _loc2_.initData(param1);
            AuctionControl.getInstance().shareList.push(_loc2_);
            _loc4_++;
         }
         AuctionControl.getInstance().updateShareList();
         AuctionControl.getInstance().showAuctionMainIcon();
      }
      
      private static function receiveShareMoneyReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("领取分红成功,获得" + _loc3_ + "银两");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "money":_loc3_
               });
               ReportLogUtils.send(_loc2_,"getShareMoney");
               break;
            case 1:
               prompt("分红已领取");
               break;
            case 2:
               prompt("还不能领取分红");
               break;
            default:
               prompt("领取失败" + _loc5_);
         }
      }
      
      private static function receiveAuctionList(param1:ByteArray) : void
      {
         var _loc2_:AuctionDetailData = null;
         var _loc4_:int = 0;
         var _loc3_:int = param1.readInt();
         AuctionControl.getInstance().campAuctionRecordList = [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = new AuctionDetailData();
            _loc2_.initAuctionData(param1);
            AuctionControl.getInstance().campAuctionRecordList.push(_loc2_);
            _loc4_++;
         }
         AuctionControl.getInstance().updateCampAuctionRecordList();
      }
      
      private static function receiveAuctionGoodsUpdate(param1:ByteArray) : void
      {
         var _loc7_:String = param1.readUTF();
         var _loc4_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc2_:AuctionData = AuctionControl.getInstance().getAuctionGoods(_loc7_);
         if(_loc2_)
         {
            _loc2_.pricePlayerId = _loc4_;
            _loc2_.status = _loc8_;
            _loc2_.price = _loc3_;
            _loc2_.buyPrice = _loc5_;
            _loc2_.endTime = _loc6_;
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("AUCTION_GOODS_UPDATE",_loc7_));
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

