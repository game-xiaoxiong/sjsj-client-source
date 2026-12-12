package newFunc.teamHall
{
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   
   public class TeamHallCallback
   {
      
      public function TeamHallCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30321,receiveTeamList);
         Gateway.register(30323,receiveTeamListByPassId);
         Gateway.register(30325,receiveChangeRoom);
         Gateway.register(30327,receiveRoomStartMatch);
      }
      
      private static function receiveRoomStartMatch(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         switch(_loc3_)
         {
            case 0:
               if(_loc2_ == 1)
               {
                  prompt("开始匹配队友");
               }
               else
               {
                  prompt("取消匹配队友");
               }
               TeamHallControl.getInstance().isMatch = _loc2_;
               TeamHallControl.getInstance().updateRoomData();
               break;
            case 1:
               prompt("无权开启匹配");
               break;
            case 2:
               prompt("已经是该状态中");
               break;
            case 3:
               prompt("当前房间人数已满");
               break;
            default:
               prompt("开启匹配失败" + _loc3_);
         }
      }
      
      private static function receiveChangeRoom(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         switch(_loc3_)
         {
            case 0:
               prompt("切换副本成功");
               TeamHallControl.getInstance().selectedPassId = _loc2_;
               TeamHallControl.getInstance().updateRoomData();
               break;
            case 1:
               prompt("队长才能切换");
               break;
            case 2:
               prompt("当前不在房间");
               break;
            case 3:
               prompt("不能切换为相同的副本");
               break;
            case 4:
               prompt("副本id不存在");
               break;
            default:
               prompt("切换副本失败" + _loc3_);
         }
      }
      
      private static function receiveTeamList(param1:ByteArray) : void
      {
         readTeamListInfo(param1);
      }
      
      private static function receiveTeamListByPassId(param1:ByteArray) : void
      {
         readTeamListInfo(param1);
      }
      
      private static function readTeamListInfo(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc3_:TeamRoomData = null;
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc2_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc3_ = new TeamRoomData();
            _loc3_.initData(param1);
            _loc2_.push(_loc3_);
            _loc6_++;
         }
         TeamHallControl.getInstance().updateTeamList(_loc2_);
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

