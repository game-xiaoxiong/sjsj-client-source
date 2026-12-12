package newFunc.deityWeaponLottery
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class DeityWeaponLotteryCallback
   {
      
      public function DeityWeaponLotteryCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8965,receiveDeityWeaponLotteryData);
         Gateway.register(8967,receiveWeaponLotterySelect);
         Gateway.register(8969,receiveDeityWeaponLottery);
         Gateway.register(8983,receiveWeaponLotteryExch);
      }
      
      private static function receiveDeityWeaponLotteryData(param1:ByteArray) : void
      {
         var _loc8_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc7_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         DeityWeaponLotteryControl.getInstance().m_buyCut = _loc8_;
         DeityWeaponLotteryControl.getInstance().m_totalEnergy = _loc5_;
         DeityWeaponLotteryControl.getInstance().m_energy = _loc9_;
         DeityWeaponLotteryControl.getInstance().m_luckValue = _loc4_;
         DeityWeaponLotteryControl.getInstance().m_bigReward = _loc6_;
         DeityWeaponLotteryControl.getInstance().m_exchNum = _loc2_;
         DeityWeaponLotteryControl.getInstance().m_resArr = _loc7_;
         if(_loc6_)
         {
            DeityWeaponLotteryControl.getInstance().openPanel();
         }
         else
         {
            DeityWeaponLotteryControl.getInstance().openSelectPanel();
         }
         DeityWeaponLotteryControl.getInstance().updatePanel();
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "buyCut":_loc8_,
            "totalEnergy":_loc5_,
            "energy":_loc9_,
            "luckValue":_loc4_,
            "bigReward":_loc6_,
            "exchNum":_loc2_
         });
         ReportLogUtils.send(_loc3_,"receiveDeityWeaponLotteryDetail");
      }
      
      private static function receiveWeaponLotterySelect(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("选择成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "bigRewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveDeityWeaponLottery");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("能量不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未选择大奖");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
      
      private static function receiveDeityWeaponLottery(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc16_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc10_:PropBaseData = null;
         var _loc14_:Array = null;
         var _loc15_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:Array = null;
         var _loc17_:String = null;
         var _loc9_:PromptMsgCanCallBack = null;
         _loc8_ = 0;
         var _loc13_:Vector.<PropBaseData> = new Vector.<PropBaseData>();
         var _loc11_:int = param1.readShort();
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc12_:String = "";
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc16_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc10_ = GameData.g_propList.getProp(_loc16_);
            _loc10_.curHeapNum = _loc4_;
            if(_loc2_)
            {
               _loc10_.quality = _loc2_;
            }
            if(_loc10_.ItemKind2 == 187)
            {
               _loc10_.quality = 6;
            }
            if(_loc10_.ItemKind2 == 211)
            {
               _loc14_ = [];
               _loc15_ = param1.readByte();
               _loc8_ = 0;
               while(_loc8_ < _loc15_)
               {
                  _loc14_.push(param1.readInt());
                  _loc8_++;
               }
               _loc10_.specId = "reward_" + _loc10_.itemId;
               _loc10_.mentalMethodEntryList = _loc14_;
            }
            _loc12_ += _loc16_ + "," + _loc4_ + "," + _loc2_ + "|";
            _loc13_.push(_loc10_);
            _loc7_++;
         }
         switch(_loc11_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("抽奖成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Lottery":_loc12_,
                  "type":_loc5_
               });
               ReportLogUtils.send(_loc3_,"receiveDeityWeaponLottery");
               _loc17_ = "恭喜获得以下奖励";
               _loc9_ = new PromptMsgCanCallBack(_loc17_,"系统提示",4);
               _loc9_.yesLabel = "确认";
               _loc8_ = 0;
               while(_loc8_ < _loc13_.length)
               {
                  _loc9_.pustProp(_loc13_[_loc8_]);
                  _loc8_++;
               }
               PromptWindowControl.getInstance().prompt(_loc9_);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未选择大奖");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc11_);
         }
      }
      
      private static function receiveWeaponLotteryExch(param1:ByteArray) : void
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
                  "ExchId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveDeityWeaponLottery");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有该兑换");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("达到最大兑换次数");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("兑换物不足");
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

