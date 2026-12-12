package newFunc.beastWordMap
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.kingdom.KingdomModule;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import utils.ByteArrayUtils;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class BeastWorldCallback
   {
      
      public function BeastWorldCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1185,receiveBeastGiveData);
         Gateway.register(1187,receiveBeastGiveReward);
         Gateway.register(8914,receiveMoringStarReward);
         Gateway.register(8929,receiveBeastSpeedRank);
         Gateway.register(8957,receiveBeastRankList);
         Gateway.register(8959,receiveBeastRankData);
         Gateway.register(8961,receiveBeastRankTaskReward);
         Gateway.register(8963,receiveBeastRankExch);
      }
      
      private static function receiveBeastGiveData(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         BeastWorldControl.getInstance().isRequest = _loc2_;
         switch(_loc2_)
         {
            case 0:
               NewStoryModule.getInstance().startStory(160331);
         }
      }
      
      private static function receiveBeastGiveReward(param1:ByteArray) : void
      {
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:Array = null;
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               _loc3_ = new PromptMsgCanCallBack("恭喜你成功领取火麒麟，进入异兽营背包认主吧","系统提示",1,onGo);
               _loc3_.yesLabel = "马上认主";
               _loc3_.tipContent = "双击天命兽即可认主";
               PromptWindowControl.getInstance().prompt(_loc3_);
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc2_,"receiveBeastGvie");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
      
      private static function onGo() : void
      {
         KingdomModule.getInstance().openPanel();
         KingdomModule.getInstance().openAnimalCampPanel();
         NewStoryModule.getInstance().startStory(160341);
      }
      
      private static function receiveMoringStarReward(param1:ByteArray) : void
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
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc2_,"receiveMoringStarReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc3_);
         }
      }
      
      private static function receiveBeastSpeedRank(param1:ByteArray) : void
      {
         var _loc2_:BeastSpeedRankData = null;
         var _loc3_:int = 0;
         var _loc12_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc11_:String = null;
         var _loc13_:int = 0;
         var _loc5_:int = 0;
         var _loc10_:int = 0;
         var _loc14_:int = 0;
         var _loc6_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         BeastWorldControl.getInstance().beastSpeedRankList = [];
         _loc3_ = 0;
         while(_loc3_ < _loc8_)
         {
            _loc12_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc2_ = new BeastSpeedRankData(_loc3_ + 1,_loc12_);
            _loc4_ = 0;
            while(_loc4_ < _loc9_)
            {
               _loc7_ = param1.readInt();
               _loc11_ = param1.readUTF();
               _loc13_ = param1.readInt();
               _loc5_ = param1.readInt();
               _loc10_ = param1.readInt();
               _loc14_ = param1.readInt();
               _loc2_.playerList.push([_loc7_,_loc11_,_loc13_,_loc5_,_loc10_,_loc14_]);
               _loc4_++;
            }
            BeastWorldControl.getInstance().beastSpeedRankList.push(_loc2_);
            _loc3_++;
         }
         BeastWorldControl.getInstance().updateSpeedList();
      }
      
      private static function receiveBeastRankList(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc10_:int = 0;
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc9_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc10_ = param1.readInt();
            _loc5_ = param1.readUTF();
            _loc3_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc9_.push([_loc10_,_loc5_,_loc3_,_loc7_]);
            _loc6_++;
         }
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "score":_loc8_
         });
         ReportLogUtils.send(_loc2_,"receiveBeastActivity");
         BeastWorldControl.getInstance().m_score = _loc8_;
         BeastWorldControl.getInstance().m_rankArr = _loc9_;
         BeastWorldControl.getInstance().updateActivityPanel();
      }
      
      private static function receiveBeastRankData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = param1.readInt();
         var _loc4_:Array = [];
         var _loc5_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc6_ = param1.readInt();
            _loc3_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc4_.push([_loc6_,_loc3_,_loc8_,_loc9_]);
            _loc7_++;
         }
         var _loc11_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         BeastWorldControl.getInstance().m_propNum = _loc10_;
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "allNum":_loc10_
         });
         ReportLogUtils.send(_loc2_,"receiveBeastActivity");
         BeastWorldControl.getInstance().receiveAllData(_loc4_,_loc11_);
         BeastWorldControl.getInstance().updateActivityPanel();
      }
      
      private static function receiveBeastRankTaskReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "rewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveBeastActivity");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未完成");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
      
      private static function receiveBeastRankExch(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("兑换成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "exchId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveBeastActivity");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("兑换不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("兑换达到上限");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
   }
}

