package func.fairyLand
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class FairyLandCallback
   {
      
      public function FairyLandCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9347,onReceiveAllData);
         Gateway.register(9349,onReceiveReward);
      }
      
      private static function onReceiveAllData(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:Array = [];
         var _loc3_:int = param1.readShort();
         _loc5_ = 0;
         while(_loc5_ < 10)
         {
            _loc4_ = param1.readInt();
            _loc2_ = param1.readShort();
            _loc6_.push([_loc4_,_loc2_]);
            _loc5_++;
         }
         FairyLandControl.getInstance().m_adventureList = _loc6_;
         FairyLandControl.getInstance().m_bigReward = _loc3_;
         FairyLandControl.getInstance().updateSuiXuFindPanel();
      }
      
      private static function onReceiveReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "adventureId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveFairyLand");
               prompt("领取成功");
               break;
            case 1:
               prompt("有副本未完成");
               break;
            case 2:
               prompt("奖励已领取");
               break;
            case 3:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

