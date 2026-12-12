package func.ThirteenHours.TimeTravelCorridor
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class TimeTravelCorridorCallback
   {
      
      public function TimeTravelCorridorCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9250,onReceiveEnterPointData);
         Gateway.register(9252,onReceiveSetSoulData);
         Gateway.register(9254,onReceiveSelectBuff);
         Gateway.register(9256,onReceiveRecoverHP);
         Gateway.register(9258,onReceiveReset);
      }
      
      private static function onReceiveEnterPointData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc10_:int = 0;
         var _loc12_:int = 0;
         var _loc3_:int = 0;
         var _loc11_:int = 0;
         _loc4_ = 0;
         _loc10_ = 0;
         _loc12_ = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc7_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc17_:int = param1.readShort();
         var _loc16_:int = param1.readShort();
         var _loc8_:int = param1.readShort();
         TimeTravelCorridorControl.getInstance().m_curEventType = _loc8_;
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "curLine":_loc17_,
                  "curPosition":_loc16_,
                  "eventType":_loc8_
               });
               ReportLogUtils.send(_loc2_,"receiveTimeTravelCorridorLine");
               if(_loc8_ == 1 || _loc8_ == 2 || _loc8_ == 8)
               {
                  _loc9_ = param1.readShort();
                  _loc6_ = param1.readInt();
                  if(_loc9_ == 2)
                  {
                     _loc4_ = param1.readShort();
                     _loc10_ = param1.readShort();
                     _loc12_ = param1.readShort();
                     TimeTravelCorridorControl.getInstance().openBuffPanel(_loc4_,_loc10_,_loc12_);
                     return;
                  }
               }
               else if(_loc8_ == 5)
               {
                  _loc3_ = param1.readShort();
                  _loc11_ = param1.readInt();
                  TimeTravelCorridorControl.getInstance().setEventCardOfBoxReward(_loc3_,_loc11_);
               }
               else if(_loc8_ == 6)
               {
                  _loc4_ = param1.readShort();
                  _loc10_ = param1.readShort();
                  _loc12_ = param1.readShort();
                  _loc13_ = param1.readShort();
                  _loc14_ = param1.readShort();
                  _loc15_ = param1.readShort();
                  _loc7_ = [_loc4_,_loc10_,_loc12_,_loc13_,_loc14_,_loc15_];
                  TimeTravelCorridorControl.getInstance().setEventCardOfShop(_loc7_);
               }
               TimeTravelCorridorControl.getInstance().openEventCardPanel(_loc8_);
               break;
            case 1:
               prompt("请先通关上一个节点");
               break;
            case 2:
               prompt("当前节点已完成");
               break;
            case 3:
               prompt("未设置出战武魂");
               break;
            case 4:
               prompt("所有武魂已阵亡");
               break;
            case 5:
               prompt("无法进入该关卡，请按正确路线行走");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveSetSoulData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:String = null;
         var _loc5_:int = param1.readShort();
         var _loc2_:int = param1.readShort();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc6_ = param1.readShort();
            _loc3_ = param1.writeUTF();
            _loc4_++;
         }
         switch(_loc5_)
         {
            case 0:
               TimeTravelCorridorControl.getInstance().closeSelectSoulPanel();
               break;
            case 1:
               prompt("武魂数量超过限制或为空");
               break;
            case 2:
               prompt("武魂重复");
               break;
            case 3:
               prompt("武魂不存在");
               break;
            case 4:
               prompt("不是武魂");
               break;
            case 5:
               prompt("非GP玩家不能装备GP武魂");
               break;
            case 6:
               prompt("被镶嵌在兵营训练中,或在探寻异宝中");
               break;
            case 7:
               prompt("被武魂已过期");
               break;
            case 8:
               prompt("需要出战60级以上的武魂");
               break;
            default:
               TimeTravelCorridorControl.getInstance().updateSelectSoulPanel();
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveSelectBuff(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         TimeTravelCorridorControl.getInstance().closeBuffPanel();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "eventIndex":_loc3_,
                  "buffIndex":_loc6_,
                  "timeScore":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveTimeTravelCorridorBuff");
               prompt("成功添加buff");
               TimeTravelCorridorControl.getInstance().m_buffIndex = 0;
               TimeTravelCorridorControl.getInstance().updateShopPanel();
               break;
            case 1:
               prompt("没有可选择的buff");
               break;
            case 2:
               prompt("buff不存在");
               break;
            case 3:
               prompt("时空币不足");
               break;
            case 4:
               prompt("该关卡已完成");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveRecoverHP(param1:ByteArray) : void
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
                  "eventIndex":_loc3_,
                  "timeScore":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveTimeTravelCorridorRecoverHp");
               prompt("血量已回复");
               TimeTravelCorridorControl.getInstance().m_soltId = 0;
               TimeTravelCorridorControl.getInstance().closeBedPanel();
               TimeTravelCorridorControl.getInstance().updateShopPanel();
               break;
            case 1:
               prompt("选择一名武魂确认恢复");
               break;
            case 2:
               prompt("血量已满");
               break;
            case 3:
               prompt("时空币不足");
               break;
            case 4:
               prompt("该关卡已完成");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveReset(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               TimeTravelCorridorControl.getInstance().resetData();
               break;
            case 1:
               prompt("已完成挑战，无法重置");
               break;
            default:
               prompt("失败" + _loc2_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

