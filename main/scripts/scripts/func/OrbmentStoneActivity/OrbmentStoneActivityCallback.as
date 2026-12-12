package func.OrbmentStoneActivity
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class OrbmentStoneActivityCallback
   {
      
      public function OrbmentStoneActivityCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1609,receiveAllData);
         Gateway.register(1611,receiveActivity);
         Gateway.register(1613,receiveGetReward);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:Array = [];
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = param1.readInt();
            _loc8_.push(_loc5_);
            _loc6_++;
         }
         OrbmentStoneControl.getInstance().m_activityList = _loc8_;
         OrbmentStoneControl.getInstance().resetData(_loc2_,_loc3_,_loc7_);
         OrbmentStoneControl.getInstance().updatePanel();
      }
      
      private static function receiveActivity(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("激活成功");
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
               ReportLogUtils.send(_loc2_,"receiveOrbmentStoneActivity");
               OrbmentStoneControl.getInstance().closeCrystalPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未到激活时间");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已激活");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("道具不足");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc6_);
         }
      }
      
      private static function receiveGetReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "getReward":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveOrbmentStoneActivity");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("存在未激活的水晶");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("凝铸石不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc3_);
         }
      }
   }
}

