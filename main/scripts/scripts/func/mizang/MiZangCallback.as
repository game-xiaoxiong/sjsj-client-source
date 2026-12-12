package func.mizang
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public class MiZangCallback
   {
      
      public function MiZangCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9329,receiveAllData);
         Gateway.register(9331,receiveReward);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc11_:int = 0;
         var _loc13_:int = 0;
         var _loc10_:Array = [];
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readShort();
         var _loc6_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc12_:int = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < _loc12_)
         {
            _loc7_ = param1.readShort();
            _loc11_ = param1.readShort();
            _loc13_ = param1.readShort();
            _loc10_[_loc8_] = [_loc7_,_loc11_,_loc13_];
            _loc8_++;
         }
         MiZangControl.getInstance().m_signCount = _loc5_;
         MiZangControl.getInstance().m_isBuy1 = _loc4_;
         MiZangControl.getInstance().m_isBuy2 = _loc3_;
         MiZangControl.getInstance().m_startTime = _loc6_;
         MiZangControl.getInstance().m_endTime = _loc9_;
         MiZangControl.getInstance().m_rewardList = _loc10_;
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc2_ < _loc9_)
         {
            TopButtonControl.getInstance().addDynamicBtn(1070);
            MiZangControl.getInstance().update();
            MiZangControl.getInstance().updateRedPoint();
         }
         else
         {
            TopButtonControl.getInstance().removeDynamicButton(1070);
         }
      }
      
      private static function receiveReward(param1:ByteArray) : void
      {
         var _propVec:Array;
         var _rewardStr:String;
         var _count:int;
         var i:int;
         var _prop:PropBaseData;
         var _itemId:int;
         var _itemNum:int;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var j:int;
         var confirmClickCancel:*;
         var arr:Array;
         var recvBuf:ByteArray = param1;
         var _ret:int = recvBuf.readShort();
         var _type:int = recvBuf.readShort();
         var _day:int = recvBuf.readShort();
         switch(_ret)
         {
            case 0:
               confirmClickCancel = function():void
               {
               };
               PromptControl.getInstance().autoDestroyText("领取成功");
               _propVec = [];
               _rewardStr = "";
               _count = recvBuf.readInt();
               i = 0;
               while(i < _count)
               {
                  _itemId = recvBuf.readInt();
                  _itemNum = recvBuf.readInt();
                  _prop = GameData.g_propList.getProp(_itemId);
                  _prop.curHeapNum = _itemNum;
                  _propVec.push(_prop);
                  _rewardStr = _rewardStr + _itemId + ":" + _itemNum + ",";
                  i = i + 1;
               }
               _str = "恭喜获得以下奖励";
               _prompt = new PromptMsgCanCallBack(_str,"系统提示",4,confirmClickCancel);
               _prompt.yesLabel = "确认";
               j = 0;
               while(j < _propVec.length)
               {
                  _prompt.pustProp(_propVec[j]);
                  j = j + 1;
               }
               PromptWindowControl.getInstance().prompt(_prompt);
               arr = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Type":_type,
                  "Day":_day,
                  "Reward":_rewardStr
               });
               ReportLogUtils.send(arr,"receiveMiZang");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未签到");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 5:
               if(_type == 2)
               {
                  PromptControl.getInstance().autoDestroyText("未开通璇玑宝库");
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("未开通乾坤秘藏");
               }
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("没有可领取的奖励");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _ret);
         }
      }
   }
}

