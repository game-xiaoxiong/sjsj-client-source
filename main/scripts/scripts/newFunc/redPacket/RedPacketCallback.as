package newFunc.redPacket
{
   import control.ui.ChatControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class RedPacketCallback
   {
      
      public function RedPacketCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9211,receiveRedPacketData);
         Gateway.register(9213,receiveSendList);
         Gateway.register(9215,receiveGetRedPacket1);
         Gateway.register(9216,receiveRedPacketStatus);
         Gateway.register(9218,receiveRedPacketRank);
      }
      
      private static function receiveRedPacketRank(param1:ByteArray) : void
      {
         var _loc4_:Object = null;
         var _loc6_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc4_ = {};
            _loc4_.id = param1.readInt();
            _loc4_.name = param1.readUTF();
            _loc4_.count = param1.readInt();
            _loc4_.gold = param1.readInt();
            _loc2_.push(_loc4_);
            _loc6_++;
         }
         var _loc5_:int = param1.readInt();
         RedPacketControl.getInstance().m_myChargeTotalGoldCount = _loc5_;
         RedPacketControl.getInstance().m_rankList = _loc2_;
         RedPacketControl.getInstance().updateRedPacketRank(_loc2_);
      }
      
      private static function receiveRedPacketStatus(param1:ByteArray) : void
      {
         var _loc3_:String = param1.readUTF();
         var _loc10_:String = param1.readUTF();
         var _loc2_:int = param1.readInt();
         var _loc7_:String = "发红包了，快点抢！手慢就没有啦！";
         var _loc9_:String = "<a href=\'event:red_packet," + _loc10_ + "\'>";
         var _loc8_:String = "</a>";
         var _loc4_:String = "<font color=\'#00ff00\'><u>";
         var _loc5_:String = "</font></u>";
         _loc7_ += _loc4_ + _loc9_ + "[马上抢红包]" + _loc8_ + _loc5_;
         var _loc6_:DataChatMsg = new DataChatMsg();
         _loc6_.msgStr = _loc7_;
         _loc6_.channelId = 0;
         _loc6_.playerID = _loc2_;
         _loc6_.playerName = _loc3_;
         RedPacketSend.requestRedPacketData();
         ChatControl.getInstance().addChatMsg(_loc6_);
      }
      
      private static function receiveRedPacketData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc12_:int = 0;
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc11_:Array = [];
         var _loc6_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc14_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc13_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc13_)
         {
            _loc12_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc5_ = param1.readShort();
            _loc11_.push([_loc12_,_loc9_,_loc5_]);
            _loc7_++;
         }
         RedPacketControl.getInstance().m_allGold = _loc6_;
         RedPacketControl.getInstance().m_totalYuanBaoCount = _loc10_;
         RedPacketControl.getInstance().m_leftCount = _loc3_;
         RedPacketControl.getInstance().m_todayGet = _loc2_;
         RedPacketControl.getInstance().m_totalGet = _loc8_;
         RedPacketControl.getInstance().m_state = _loc14_;
         RedPacketControl.getInstance().m_leftTime = _loc4_;
         RedPacketControl.getInstance().m_leftTimeOrign = _loc4_;
         RedPacketControl.getInstance().m_yuanbaoTaskList = _loc11_;
         RedPacketControl.getInstance().updateMainPanel();
         RedPacketControl.getInstance().updateRedPacketGetList();
         RedPacketControl.getInstance().updateYuanBaoTaskPanel();
      }
      
      private static function receiveSendList(param1:ByteArray) : void
      {
         var _loc3_:Object = null;
         var _loc5_:int = 0;
         var _loc4_:int = param1.readInt();
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_ = {};
            _loc3_.id = param1.readUTF();
            _loc3_.time = param1.readInt();
            _loc3_.playerName = param1.readUTF();
            _loc3_.playerId = param1.readInt();
            _loc3_.type = param1.readInt();
            _loc3_.luckGold = param1.readInt();
            _loc2_.push(_loc3_);
            _loc5_++;
         }
         RedPacketControl.getInstance().updateSendList(_loc2_);
      }
      
      private static function receiveGetRedPacket1(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         var _loc8_:int;
         switch(_loc8_ = param1.readShort())
         {
            case 0:
               _loc6_ = param1.readInt();
               _loc4_ = param1.readInt();
               _loc2_ = param1.readInt();
               _loc7_ = param1.readInt();
               _loc5_ = param1.readInt();
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ret":_loc8_,
                  "goldNum":_loc6_,
                  "leftCount":_loc4_,
                  "todayGet":_loc2_,
                  "totalGet":_loc7_,
                  "totalGetYuanBaoCount":_loc5_
               });
               ReportLogUtils.send(_loc3_,"yuanBaoGetDetail");
               prompt("接福成功");
               RedPacketControl.getInstance().openYuanBaoPanel(_loc6_,_loc4_);
               break;
            case 1:
               prompt("吉时未到");
               break;
            case 2:
               prompt("剩余次数不足");
               break;
            case 3:
               prompt("剩余元宝数量不足");
         }
      }
      
      private static function receiveGetRedPacket(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc7_:Object = null;
         var _loc8_:int = 0;
         var _loc3_:Array = null;
         var _loc9_:int;
         switch(_loc9_ = param1.readInt())
         {
            case 0:
            case 1:
               _loc5_ = 0;
               if(_loc9_ == 0)
               {
                  _loc5_ = param1.readInt();
                  prompt("手气真好，获得元宝x" + _loc5_);
               }
               else
               {
                  prompt("手慢了，红包已被抢光了");
               }
               _loc6_ = {};
               _loc6_.myGold = _loc5_;
               _loc6_.id = param1.readUTF();
               _loc6_.playerName = param1.readUTF();
               _loc6_.playerId = param1.readInt();
               _loc6_.gpLvl = param1.readInt();
               _loc6_.sex = param1.readByte();
               _loc6_.maxCount = param1.readInt();
               _loc6_.getCount = param1.readInt();
               _loc6_.maxGold = param1.readInt();
               _loc6_.getGold = param1.readInt();
               _loc6_.charge = param1.readInt();
               _loc4_ = param1.readInt();
               _loc2_ = [];
               _loc8_ = 0;
               while(_loc8_ < _loc4_)
               {
                  _loc7_ = {};
                  _loc7_.id = param1.readInt();
                  _loc7_.name = param1.readUTF();
                  _loc7_.sex = param1.readByte();
                  _loc7_.gold = param1.readInt();
                  _loc2_.push(_loc7_);
                  _loc8_++;
               }
               _loc6_.list = _loc2_;
               RedPacketControl.getInstance().redPacketObject = _loc6_;
               RedPacketControl.getInstance().openRedPacketDetailPanel();
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ret":_loc9_,
                  "gold":_loc5_,
                  "sender":_loc6_.playerName,
                  "charge":_loc6_.charge
               });
               ReportLogUtils.send(_loc3_,"redPacketGetDetail");
               break;
            case 2:
               prompt("今日领取红包元宝额度已达上限");
               break;
            case 3:
               prompt("红包不存在");
               break;
            case 4:
               prompt("红包领取时间已经过");
               break;
            case 5:
               prompt("今日领取红包个数已达上限");
               break;
            case 6:
               prompt("已领取过该红包");
               break;
            default:
               prompt("领取失败" + _loc9_);
         }
         RedPacketSend.requestRedPacketData();
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

