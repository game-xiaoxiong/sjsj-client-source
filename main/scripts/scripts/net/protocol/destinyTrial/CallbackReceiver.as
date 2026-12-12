package net.protocol.destinyTrial
{
   import control.AchieveRewardControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import func.destinyTrial.DestinyTrialControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public final class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.destinyTrial.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5771,receiveDestinyTrialInfo);
         Gateway.register(5773,receiveDestinyTrialTaskReward);
         Gateway.register(5775,receiveDestinyTrialExchange);
         Gateway.register(5777,receiveDestinyTrialOpen);
         Gateway.register(5787,receiveDestinyTrialLevelUp);
         Gateway.register(8977,receiveDestinyTrialSocialData);
      }
      
      public static function receiveDestinyTrialInfo(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc12_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         _loc3_ = 0;
         var _loc2_:int = 0;
         var _loc13_:int = 0;
         DestinyTrialControl.getInstance().isResetReward = param1.readShort();
         DestinyTrialControl.getInstance().startTime = param1.readInt();
         DestinyTrialControl.getInstance().endTime = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:Boolean = false;
         if(DestinyTrialControl.getInstance().endTime > 0)
         {
            _loc7_ = DateManage.getInstance().getCheckedNowTime().time / 1000;
            if(_loc7_ > DestinyTrialControl.getInstance().endTime)
            {
               _loc5_ = true;
            }
         }
         if(_loc4_ == 0 || _loc5_)
         {
            TopButtonControl.getInstance().removeDynamicButton(1039);
         }
         else
         {
            TopButtonControl.getInstance().addDynamicBtn(1039);
            DestinyTrialControl.getInstance().currId = _loc4_;
         }
         var _loc14_:int = param1.readInt();
         if(_loc14_ == 1)
         {
            DestinyTrialControl.getInstance().openDestinyTrialOpen();
         }
         DestinyTrialControl.getInstance().openType = param1.readInt();
         DestinyTrialControl.getInstance().currLvl = param1.readInt();
         DestinyTrialControl.getInstance().currExp = param1.readInt();
         DestinyTrialControl.getInstance().lastOpenType = param1.readInt();
         var _loc10_:int = param1.readInt();
         DestinyTrialControl.getInstance().taskList = [];
         _loc3_ = 0;
         while(_loc3_ < _loc10_)
         {
            _loc8_ = param1.readInt();
            _loc12_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc6_ = param1.readInt();
            DestinyTrialControl.getInstance().taskList.push([_loc8_,_loc12_,_loc9_,_loc6_]);
            _loc3_++;
         }
         DestinyTrialControl.getInstance().lvlRewardList = [[],[]];
         var _loc11_:int = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc11_)
         {
            _loc2_ = param1.readInt();
            _loc13_ = param1.readInt();
            DestinyTrialControl.getInstance().lvlRewardList[_loc2_][_loc13_] = 1;
            _loc3_++;
         }
         DestinyTrialControl.getInstance().updatePanelData();
      }
      
      public static function receiveDestinyTrialTaskReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_.toString())
         {
            case "0":
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"destinyTrialTaskReward");
               break;
            case "1":
               PromptControl.getInstance().autoDestroyText("任务未达成");
               break;
            case "2":
               PromptControl.getInstance().autoDestroyText("奖励已领取过");
               break;
            case "3":
               PromptControl.getInstance().autoDestroyText("背包空间不足");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
      
      public static function receiveDestinyTrialExchange(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc7_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "type":_loc4_,
               "level":_loc7_
            });
            ReportLogUtils.send(_loc2_,"destinyTrialLevelReward");
            _loc5_++;
         }
         switch(_loc6_.toString())
         {
            case "0":
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case "1":
               PromptControl.getInstance().autoDestroyText("等级未达到");
               break;
            case "2":
               PromptControl.getInstance().autoDestroyText("奖励已领取");
               break;
            case "3":
               PromptControl.getInstance().autoDestroyText("背包空间不足");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc6_);
         }
      }
      
      public static function receiveDestinyTrialOpen(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:PropBaseData = null;
         var _loc3_:Array = null;
         var _loc11_:Array = null;
         var _loc12_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc2_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc5_)
         {
            _loc4_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc10_ = GameData.g_propList.getProp(_loc4_);
            if(_loc10_)
            {
               _loc10_.curHeapNum = _loc9_;
               _loc2_.push(_loc10_);
            }
            _loc8_++;
         }
         var _loc6_:int = param1.readInt();
         switch(_loc12_.toString())
         {
            case "0":
               PromptControl.getInstance().autoDestroyText("开启成功");
               if(_loc2_.length > 0)
               {
                  AchieveRewardControl.getInstance().openInfoPanel(_loc2_);
               }
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "lvl":DestinyTrialControl.getInstance().currLvl,
                  "account":GameData.me.account,
                  "openType":_loc7_,
                  "cost":_loc6_,
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc3_,"destinyTrialOpen");
               DestinyTrialControl.getInstance().closeBuyPanel();
               break;
            case "1":
               PromptControl.getInstance().autoDestroyText("已经开启了");
               break;
            case "2":
               PromptControl.getInstance().autoDestroyText("元宝不足");
               break;
            case "3":
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            case "4":
               PromptControl.getInstance().autoDestroyText("已重置");
               break;
            case "5":
               PromptControl.getInstance().autoDestroyText("珍藏试炼奖励全部领取后才可重置");
               break;
            case "10":
               PromptControl.getInstance().autoDestroyText("重置成功");
               _loc11_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "lvl":DestinyTrialControl.getInstance().currLvl,
                  "account":GameData.me.account,
                  "openType":_loc7_,
                  "cost":_loc6_,
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc11_,"destinyTrialReset");
               DestinyTrialControl.getInstance().closeResetPanel();
               break;
            default:
               PromptControl.getInstance().autoDestroyText("开启失败" + _loc12_);
         }
      }
      
      public static function receiveDestinyTrialLevelUp(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:PropBaseData = null;
         var _loc3_:Array = null;
         var _loc10_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc2_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc4_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc9_ = GameData.g_propList.getProp(_loc4_);
            if(_loc9_)
            {
               _loc9_.curHeapNum = _loc8_;
               _loc2_.push(_loc9_);
            }
            _loc7_++;
         }
         var _loc6_:int = param1.readInt();
         switch(_loc10_.toString())
         {
            case "0":
               PromptControl.getInstance().autoDestroyText("升级成功");
               if(_loc2_.length > 0)
               {
                  AchieveRewardControl.getInstance().openInfoPanel(_loc2_);
               }
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "account":GameData.me.account,
                  "cost":_loc6_,
                  "lvl":DestinyTrialControl.getInstance().currLvl,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc3_,"destinyTrialLevelUp");
               DestinyTrialControl.getInstance().closeDestinyTrialOpen();
               break;
            case "1":
               PromptControl.getInstance().autoDestroyText("未开启超值开启");
               break;
            case "2":
               PromptControl.getInstance().autoDestroyText("元宝不足");
               break;
            case "3":
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            case "4":
               PromptControl.getInstance().autoDestroyText("开启失败");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("开启失败" + _loc10_);
         }
      }
      
      public static function receiveDestinyTrialSocialData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         _loc2_ = 0;
         var _loc5_:Boolean = param1.readInt() == 1;
         var _loc3_:int = param1.readInt();
         DestinyTrialControl.getInstance().socialExpGet = _loc5_;
         DestinyTrialControl.getInstance().myHelpList = [];
         DestinyTrialControl.getInstance().helpMeList = [];
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc2_ = param1.readInt();
            DestinyTrialControl.getInstance().myHelpList.push(_loc2_);
            _loc6_++;
         }
         var _loc4_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _loc2_ = param1.readInt();
            DestinyTrialControl.getInstance().helpMeList.push(_loc2_);
            _loc7_++;
         }
         DestinyTrialControl.getInstance().socicalExp = param1.readInt();
         if(DestinyTrialControl.getInstance().destinyTrialPanel)
         {
            if(DestinyTrialControl.getInstance().refreshAllSocialRender)
            {
               DestinyTrialControl.getInstance().destinyTrialPanel.refreshSocialPage();
            }
         }
      }
      
      public static function receiveDestinyTrialHelp(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("助力成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "account":GameData.me.account,
                  "friendId":_loc3_,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc2_,"destinyTrialMyHelp");
               DestinyTrialControl.getInstance().destinyTrialPanel.updateSocialRenderItem(_loc3_);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("今天已达到助力上限");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经助力");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("对方不是好友");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("助力失败" + _loc4_);
         }
      }
      
      public static function receiveSocialGetExp(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch((_loc4_ = param1.readShort()).toString())
         {
            case "0":
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "account":GameData.me.account,
                  "getExp":_loc3_,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc2_,"destinyTrialSocialGetExp");
               if(DestinyTrialControl.getInstance().destinyTrialPanel)
               {
                  DestinyTrialControl.getInstance().destinyTrialPanel.refreshSocialData();
               }
               break;
            case "1":
               PromptControl.getInstance().autoDestroyText("今日已领取");
               break;
            case "2":
               PromptControl.getInstance().autoDestroyText("没有经验");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
   }
}

