package func.adventureContract
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class AdventureContractCallback
   {
      
      public function AdventureContractCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9305,receiveAllData);
         Gateway.register(9307,receiveReward);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:int = 0;
         var _loc10_:int = 0;
         _loc5_ = 0;
         var _loc12_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:Array = [];
         var _loc3_:Array = [];
         var _loc13_:int = param1.readShort();
         var _loc6_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc9_)
         {
            _loc11_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc10_ = param1.readShort();
            _loc7_.push([_loc11_,_loc2_,_loc10_]);
            _loc5_++;
         }
         var _loc8_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc8_)
         {
            _loc12_ = param1.readInt();
            _loc4_ = param1.readShort();
            _loc3_.push([_loc12_,_loc4_]);
            _loc5_++;
         }
         if(_loc13_ == 0)
         {
            TopButtonControl.getInstance().addDynamicBtn(89);
            AdventureContractControl.getInstance().m_taskList = _loc7_;
            AdventureContractControl.getInstance().m_rewardList = _loc3_;
            AdventureContractControl.getInstance().m_score = _loc6_;
            AdventureContractControl.getInstance().update();
            AdventureContractControl.getInstance().updateRedPoint();
         }
         else
         {
            TopButtonControl.getInstance().removeDynamicButton(89);
         }
      }
      
      private static function receiveReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Id":_loc4_,
                  "Type":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveAdventureContract");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("历练值不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
   }
}

