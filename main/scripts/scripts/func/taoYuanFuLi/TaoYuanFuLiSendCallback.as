package func.taoYuanFuLi
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class TaoYuanFuLiSendCallback
   {
      
      public function TaoYuanFuLiSendCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9289,receiveAllData);
         Gateway.register(9291,receiveOnline);
         Gateway.register(9293,receiveDayReward);
         Gateway.register(9295,receiveBuyCard);
         Gateway.register(9297,receiveRetro);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc16_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc11_:Array = [];
         var _loc2_:Array = [];
         var _loc10_:int = param1.readShort();
         var _loc4_:int = param1.readShort();
         var _loc12_:int = param1.readShort();
         var _loc17_:int = param1.readShort();
         var _loc18_:int = param1.readShort();
         var _loc19_:int = param1.readShort();
         var _loc6_:int = param1.readShort();
         var _loc15_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc13_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc13_)
         {
            _loc16_ = param1.readShort();
            _loc11_[_loc7_] = _loc16_;
            _loc7_++;
         }
         var _loc14_:int = param1.readInt();
         _loc9_ = 0;
         while(_loc9_ < _loc14_)
         {
            _loc3_ = param1.readShort();
            _loc2_[_loc9_] = _loc3_;
            _loc9_++;
         }
         TaoYuanFuLiControl.getInstance().m_dayIndex = _loc18_;
         TaoYuanFuLiControl.getInstance().m_onlineType = _loc17_;
         TaoYuanFuLiControl.getInstance().m_onlineTime = _loc5_;
         TaoYuanFuLiControl.getInstance().m_onlineArray = _loc11_;
         TaoYuanFuLiControl.getInstance().m_dayArray = _loc2_;
         TaoYuanFuLiControl.getInstance().m_buyCard = _loc6_;
         TaoYuanFuLiControl.getInstance().m_isRetro = _loc19_;
         TaoYuanFuLiControl.getInstance().m_startTime = _loc15_;
         TaoYuanFuLiControl.getInstance().m_endTime = _loc8_;
         TaoYuanFuLiControl.getInstance().m_show = _loc4_;
         TaoYuanFuLiControl.getInstance().m_onlineEnd = _loc12_;
         if(_loc10_)
         {
            TopButtonControl.getInstance().addDynamicBtn(88);
            TaoYuanFuLiControl.getInstance().update();
            TaoYuanFuLiControl.getInstance().updateRedPoint();
         }
         else
         {
            TaoYuanFuLiControl.getInstance().noUpdate = true;
            TopButtonControl.getInstance().removeDynamicButton(88);
         }
      }
      
      private static function receiveOnline(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "min":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveTaoYuanFuLi");
               prompt("领取成功");
               break;
            case 1:
               prompt("活动已结束");
               break;
            case 2:
               prompt("传入值错误");
               break;
            case 3:
               prompt("在线时长不够");
               break;
            case 4:
               prompt("已经领取过了");
               break;
            case 5:
               prompt("背包满");
         }
      }
      
      private static function receiveDayReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "day":_loc3_,
                  "itemId":_loc4_,
                  "itemNum":_loc5_
               });
               ReportLogUtils.send(_loc2_,"receiveTaoYuanFuLi");
               prompt("领取成功");
               break;
            case 1:
               prompt("活动已结束");
               break;
            case 2:
               prompt("配置不存在");
               break;
            case 3:
               prompt("完成当天签到才能领取奖励");
               break;
            case 4:
               prompt("已经领取过了");
               break;
            case 5:
               prompt("背包满");
         }
      }
      
      private static function receiveBuyCard(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "buyCard":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveTaoYuanFuLi");
               prompt("成功升级为稀有魂解三选一");
               TaoYuanFuLiControl.getInstance().closeBuyPanel();
               break;
            case 1:
               prompt("已购买");
               break;
            case 2:
               prompt("元宝不足");
               break;
            case 3:
               prompt("购买失败");
               break;
            case 4:
               prompt("已领取奖励，无法升级");
         }
      }
      
      private static function receiveRetro(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "retroDay":_loc3_,
                  "retroCount":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveTaoYuanFuLi");
               prompt("补签成功");
               break;
            case 1:
               prompt("没有可补签的天数");
               break;
            case 2:
               prompt("元宝不足");
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

