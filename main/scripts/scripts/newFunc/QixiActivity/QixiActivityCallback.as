package newFunc.QixiActivity
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import utils.ByteArrayUtils;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class QixiActivityCallback
   {
      
      private static var msg:String;
      
      private static var type:int;
      
      public function QixiActivityCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8919,receiveRedLineData);
         Gateway.register(8921,receiveRedLineLinkWeave);
         Gateway.register(8923,receiveRedLineLinkWeaveReward);
         Gateway.register(8925,receiveRedLineLink);
         Gateway.register(8927,receiveRedLineLinkReward);
      }
      
      private static function receiveRedLineData(param1:ByteArray) : void
      {
         var _redLine:int;
         var _weaveArr:Array;
         var _cdTime:int;
         var _cd_ret:int;
         var _link_ret:int;
         var _num:int;
         var _lineArr:Array;
         var k:int;
         var _index1:int;
         var _index2:int;
         var recvBuf:ByteArray = param1;
         var onReward1:* = function():void
         {
            if(type == 1)
            {
               msg = "你是一名成熟的月老了，恭喜有情人终成眷属，赠送未名线*50，更多姻缘等你发现。";
            }
            else
            {
               msg = "奇怪的CP产生了？真正的有情人等你发现，姻缘线已失效，赠你未名线10个。";
            }
            var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(msg,"提示",3,onOk);
            _loc1_.yesLabel = "领取";
            PromptWindowControl.getInstance().prompt(_loc1_);
         };
         var onOk:* = function():void
         {
            QixiActivitySend.requestRedLineLinkReward();
         };
         var _arr:Array = [];
         var i:int = 0;
         while(i < 6)
         {
            _arr.push(recvBuf.readInt());
            i = i + 1;
         }
         QixiActivityControl.getInstance().avatarArr = _arr;
         _redLine = recvBuf.readInt();
         QixiActivityControl.getInstance().redLine = _redLine;
         _weaveArr = ByteArrayUtils.readArrayInfo(recvBuf,2,2);
         QixiActivityControl.getInstance().weaveArr = _weaveArr;
         _cdTime = recvBuf.readInt();
         _cd_ret = recvBuf.readInt();
         _link_ret = recvBuf.readInt();
         type = _link_ret;
         QixiActivityControl.getInstance().cdTime = _cdTime;
         QixiActivityControl.getInstance().cdRet = _cd_ret;
         if(_link_ret > 0)
         {
            onReward1();
         }
         _num = recvBuf.readInt();
         _lineArr = [];
         k = 0;
         while(k < _num)
         {
            _index1 = recvBuf.readInt();
            _index2 = recvBuf.readInt();
            _lineArr.push([_index1,_index2]);
            k = k + 1;
         }
         QixiActivityControl.getInstance().lineArr = _lineArr;
         QixiActivityControl.getInstance().updatePanel();
      }
      
      private static function receiveRedLineLinkWeave(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               prompt("开始编织");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "type":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveRedLineData");
               break;
            case 1:
               prompt(" cd 时间未到");
               break;
            case 2:
               prompt("奖励未领取");
               break;
            case 3:
               prompt("道具不足");
               break;
            default:
               prompt("领取失败" + _loc4_);
         }
      }
      
      private static function receiveRedLineLinkWeaveReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               prompt("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "typeReward":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveRedLineData");
               break;
            case 1:
               prompt(" cd 时间未到");
               break;
            case 2:
               prompt("奖励不存在");
               break;
            case 3:
               prompt("背包已满");
               break;
            default:
               prompt("领取失败" + _loc4_);
         }
      }
      
      private static function receiveRedLineLink(param1:ByteArray) : void
      {
         var _ret:int;
         var _index1:int;
         var _index2:int;
         var _soul1:int;
         var _soul2:int;
         var link:String;
         var linkSoul:String;
         var _type:int;
         var arr:Array;
         var _storyId:int;
         var recvBuf:ByteArray = param1;
         var onStoryOver:* = function(param1:NewStoryEvent):void
         {
            if(type == 1)
            {
               msg = "你是一名成熟的月老了，恭喜有情人终成眷属，赠送未名线*50，更多姻缘等你发现。";
            }
            else
            {
               msg = "奇怪的CP产生了？真正的有情人等你发现，姻缘线已失效，赠你未名线10个。";
            }
            var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(msg,"提示",3,onOk);
            _loc2_.yesLabel = "领取";
            Global.g_LocalEvents.removeEventListener("STORY_OVER",onStoryOver);
            PromptWindowControl.getInstance().prompt(_loc2_);
         };
         var onOk:* = function():void
         {
            QixiActivitySend.requestRedLineLinkReward();
         };
         QixiActivityControl.getInstance().updatePanel();
         _ret = recvBuf.readInt();
         _index1 = recvBuf.readInt();
         _index2 = recvBuf.readInt();
         _soul1 = recvBuf.readInt();
         _soul2 = recvBuf.readInt();
         link = _index1.toString() + "," + _index2.toString();
         linkSoul = _soul1.toString() + "," + _soul2.toString();
         if(_soul1 == 5 && _soul2 == 6 || _soul1 == 6 && _soul2 == 5)
         {
            _type = 1;
         }
         else
         {
            _type = 2;
         }
         type = _type;
         switch(_ret)
         {
            case 0:
               arr = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Link":link,
                  "linkSoul":linkSoul
               });
               ReportLogUtils.send(arr,"receiveRedLineData");
               trace(QixiActivityControl.getInstance().twoSelectPoint(_soul1,_soul2));
               _storyId = int(QixiActivityControl.storyArr[QixiActivityControl.getInstance().twoSelectPoint(_soul1,_soul2) - 1]);
               Global.g_LocalEvents.addEventListener("STORY_OVER",onStoryOver);
               NewStoryModule.getInstance().startStory(_storyId);
               break;
            case 1:
               prompt("传值错误");
               break;
            case 2:
               prompt("连线已存在");
               break;
            case 3:
               prompt("姻缘线不足");
               break;
            case 4:
               prompt("奖励未领取");
               break;
            default:
               prompt("领取失败" + _ret);
         }
      }
      
      private static function receiveRedLineLinkReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "LinkReward":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveRedLineData");
               if(_loc3_ == 1)
               {
                  prompt("获取未名线50条");
               }
               else
               {
                  prompt("获取未名线10条");
               }
               break;
            case 1:
               prompt("奖励不存在");
               break;
            case 2:
               prompt("背包满");
               break;
            default:
               prompt("领取失败" + _loc4_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

