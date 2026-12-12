package newFunc.thousandTower
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class ThousandTowerCallback
   {
      
      public function ThousandTowerCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30612,receiveThousandTowerData);
         Gateway.register(30610,receiveThousandTowerRankData);
         Gateway.register(30608,receiveEnterThousandTowerResult);
         Gateway.register(30613,receiveThousandTowerPassDetial);
      }
      
      private static function receiveThousandTowerPassDetial(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc10_:String = "通关";
         if(_loc2_ == 0)
         {
            _loc10_ = "失败";
         }
         var _loc5_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "stage":_loc4_,
            "layer":_loc9_,
            "result":_loc10_,
            "reliveCount":_loc5_,
            "warTime":_loc8_,
            "isDead":_loc7_,
            "clickEixt":_loc6_
         });
         ReportLogUtils.send(_loc3_,"thousandTowerPassDetail");
      }
      
      private static function receiveThousandTowerData(param1:ByteArray) : void
      {
         ThousandTowerControl.getInstance().currStage = param1.readInt();
         ThousandTowerControl.getInstance().currLayer = param1.readInt();
         ThousandTowerControl.getInstance().myRank = param1.readInt();
         ThousandTowerControl.getInstance().passReward = param1.readInt();
         ThousandTowerControl.getInstance().updateThousandTowerPanel();
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "stage":ThousandTowerControl.getInstance().currStage,
            "layer":ThousandTowerControl.getInstance().currLayer,
            "myRank":ThousandTowerControl.getInstance().myRank
         });
         ReportLogUtils.send(_loc2_,"ThousandTowerData");
      }
      
      private static function receiveThousandTowerRankData(param1:ByteArray) : void
      {
         var _loc6_:Object = null;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc9_:Array = null;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = param1.readInt();
         var _loc2_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _loc6_ = {};
            _loc6_.rank = param1.readInt();
            _loc6_.pid = param1.readInt();
            _loc6_.playerName = param1.readUTF();
            _loc6_.layer = param1.readInt();
            _loc6_.time = param1.readInt();
            _loc5_ = param1.readInt();
            _loc9_ = [];
            _loc8_ = 0;
            while(_loc8_ < _loc5_)
            {
               _loc10_ = param1.readInt();
               _loc3_ = param1.readInt();
               _loc9_.push([_loc10_,_loc3_]);
               _loc8_++;
            }
            _loc6_.souls = _loc9_;
            _loc2_.push(_loc6_);
            _loc7_++;
         }
         ThousandTowerControl.getInstance().updateRankData(_loc2_);
      }
      
      private static function receiveEnterThousandTowerResult(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               break;
            case 1:
               prompt("创建场景失败");
               break;
            case 2:
               prompt("当前阵容不满足进入条件");
               break;
            case 3:
               prompt("进入副本失败");
               break;
            case 4:
               prompt("已经在房间状态");
               break;
            case 5:
               prompt("本轮副本挑战活动已结束");
               break;
            case 6:
               prompt("挑战层数不存在");
               break;
            default:
               prompt("进入失败" + _loc2_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

