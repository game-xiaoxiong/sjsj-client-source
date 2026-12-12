package func.yuandan2015
{
   import control.AchieveRewardControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import func.secretTreasure.SecretTreasureControl;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public class Yuandan2015Callback
   {
      
      public function Yuandan2015Callback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8766,receive_eggs_data);
         Gateway.register(8768,onRetEggCrack);
         Gateway.register(8770,onRetST_EGGS_EXCH);
      }
      
      private static function onRetEggCrack(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:Array = [];
         var _loc11_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:String = "";
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_[_loc10_] = _loc3_;
            _loc9_ += _loc10_ + ":" + _loc3_;
            if(_loc7_ < _loc4_ - 1)
            {
               _loc9_ += ",";
            }
            _loc7_++;
         }
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc11_)
         {
            case 0:
               SecretTreasureControl.getInstance().receiveCrackRet(_loc6_);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("数量不足");
         }
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "count":_loc8_,
            "account":GameData.me.account,
            "type":_loc5_,
            "server":CommonUtils.getServerDesc(),
            "result":_loc11_,
            "getRes":_loc9_
         });
         ReportLogUtils.send(_loc2_,"breakEgg");
      }
      
      private static function onRetST_EGGS_EXCH(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:PropBaseData = null;
         var _loc13_:PropBaseData = null;
         var _loc8_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc10_:int = param1.readInt();
         var _loc12_:int = param1.readInt();
         var _loc11_:String = "";
         var _loc9_:Array = [];
         var _loc2_:Yuandan2015ConfigDataItem = Yuandan2015ConfigData.getInstance().getItem(_loc10_);
         _loc5_ = 0;
         while(_loc5_ < _loc12_)
         {
            _loc4_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc7_ = GameData.g_propList.getProp(_loc4_);
            if(_loc7_)
            {
               _loc7_.curHeapNum = _loc6_;
               _loc11_ = _loc11_ + _loc7_.name + "x" + _loc7_.curHeapNum + "、";
            }
            if(_loc2_)
            {
               _loc13_ = _loc2_.propVec[_loc5_];
               _loc13_.curHeapNum = _loc6_;
               _loc9_.push(_loc13_);
            }
            _loc5_++;
         }
         switch(_loc8_)
         {
            case 0:
               if(_loc9_.length > 0)
               {
                  AchieveRewardControl.getInstance().openInfoPanel(_loc9_);
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("兑换ID错误");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("超过最大兑换次数");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("兑换资源不合规则");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "exchangeId":_loc10_,
            "account":GameData.me.account,
            "server":CommonUtils.getServerDesc(),
            "result":_loc8_,
            "rewardStr":_loc11_
         });
         ReportLogUtils.send(_loc3_,"eggExchange");
      }
      
      private static function receive_eggs_data(param1:ByteArray) : void
      {
         var _loc21_:int = 0;
         var _loc22_:int = 0;
         var _loc17_:int = 0;
         var _loc3_:int = 0;
         var _loc23_:int = 0;
         var _loc13_:int = 0;
         var _loc6_:int = 0;
         var _loc24_:int = 0;
         var _loc12_:int = 0;
         var _loc10_:int = 0;
         var _loc14_:Array = [];
         var _loc25_:Array = [];
         var _loc19_:Array = [];
         var _loc7_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc11_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc26_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc8_:Boolean = false;
         _loc21_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc22_ = 0;
         while(_loc22_ < _loc21_)
         {
            _loc17_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            if(_loc3_)
            {
               _loc8_ = true;
            }
            _loc14_[_loc17_] = _loc3_;
            _loc22_++;
         }
         _loc21_ = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc27_:String = "";
         var _loc20_:String = "";
         _loc23_ = 0;
         while(_loc23_ < _loc21_)
         {
            _loc13_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            if(_loc13_ == 3 && _loc6_)
            {
               _loc8_ = true;
            }
            _loc25_[_loc13_] = _loc6_;
            _loc27_ += _loc13_ + ":" + _loc6_;
            if(_loc23_ < _loc21_ - 1)
            {
               _loc27_ += ",";
            }
            _loc23_++;
         }
         _loc21_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc24_ = 0;
         while(_loc24_ < _loc21_)
         {
            _loc12_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc19_[_loc12_] = _loc10_;
            _loc20_ += _loc12_ + ":" + _loc10_;
            if(_loc24_ < _loc21_ - 1)
            {
               _loc20_ += ",";
            }
            _loc24_++;
         }
         var _loc29_:Yuandan2015Data = SecretTreasureControl.getInstance().funcData;
         _loc29_.charged = _loc7_;
         _loc29_.consume = _loc2_;
         _loc29_.breakColorEgg = _loc11_;
         _loc29_.breakYellowEgg = _loc26_;
         _loc29_.eggArr = _loc14_;
         _loc29_.exchArr = _loc19_;
         _loc29_.coinArr = _loc25_;
         var _loc15_:int = 0;
         var _loc28_:int = 0;
         if(_loc14_[2])
         {
            _loc15_ = int(_loc14_[2]);
         }
         if(_loc14_[4])
         {
            _loc28_ = int(_loc14_[4]);
         }
         var _loc16_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "yellowEgg":_loc15_.toString(),
            "account":GameData.me.account,
            "server":CommonUtils.getServerDesc(),
            "colorEgg":_loc28_.toString(),
            "coinRes":_loc27_,
            "exchRes":_loc20_
         });
         ReportLogUtils.send(_loc16_,"eggDetail");
         var _loc4_:Object = TopButtonControl.getInstance().getActitiyDataByActId(9);
         var _loc18_:int = DateManage.getInstance().getCheckedTime().time / 1000;
         if(!SecretTreasureControl.getInstance().isOpen)
         {
            if(int(_loc4_["EndTime"]) - 259200 < _loc18_ && _loc8_ && SecretTreasureControl.getInstance().m_showTip)
            {
               SecretTreasureControl.getInstance().openPanel();
               _prompt = new PromptMsgCanCallBack("您还有高品质道具未使用，活动将于" + CommonUtils.getChangeTimeFormat(int(_loc4_["EndTime"]),4) + "结束，请及时使用。","系统提示",1);
               _prompt.yesLabel = "好的";
               PromptWindowControl.getInstance().prompt(_prompt);
            }
         }
         SecretTreasureControl.getInstance().update();
         SecretTreasureControl.getInstance().updateSecretTearsureCommitPanel();
      }
   }
}

