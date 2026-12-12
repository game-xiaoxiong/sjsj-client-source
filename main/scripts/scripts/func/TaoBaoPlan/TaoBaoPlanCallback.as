package func.TaoBaoPlan
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import utils.ByteArrayUtils;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class TaoBaoPlanCallback
   {
      
      public function TaoBaoPlanCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9260,onReceiveAllData);
         Gateway.register(9264,onReceiveProReward);
         Gateway.register(9268,onReceiveFeed);
         Gateway.register(9266,onReceivePickData);
         Gateway.register(9279,onReceiveLottery);
         Gateway.register(9276,onReceiveWish);
         Gateway.register(9272,onReceiveDispatchSoul);
         Gateway.register(9270,onReceiveReFreshTask);
         Gateway.register(9274,onReceiveTaskReward);
         Gateway.register(9281,onReceiveExch);
         Gateway.register(9283,onReceiveShanZiReward);
      }
      
      private static function onReceiveAllData(param1:ByteArray) : void
      {
         var _loc26_:int = 0;
         var _loc18_:int = 0;
         var _loc27_:int = 0;
         var _loc5_:int = 0;
         var _loc24_:int = 0;
         var _loc22_:int = 0;
         var _loc29_:int = 0;
         var _loc40_:int = 0;
         var _loc30_:int = 0;
         var _loc31_:int = 0;
         var _loc9_:int = 0;
         var _loc41_:int = 0;
         var _loc33_:int = 0;
         var _loc6_:int = 0;
         var _loc20_:int = 0;
         var _loc8_:Array = null;
         var _loc4_:Boolean = false;
         var _loc34_:int = 0;
         var _loc14_:String = null;
         var _loc35_:int = 0;
         var _loc23_:int = 0;
         var _loc3_:int = 0;
         var _loc42_:Array = [];
         var _loc38_:Array = [];
         var _loc32_:Array = [];
         var _loc15_:Array = [];
         var _loc36_:Array = [];
         var _loc39_:int = param1.readShort();
         var _loc12_:int = param1.readInt();
         var _loc28_:int = param1.readInt();
         var _loc25_:int = param1.readInt();
         var _loc2_:int = param1.readShort();
         var _loc37_:int = param1.readShort();
         var _loc21_:int = param1.readShort();
         TaoBaoPlanControl.getInstance().m_shanziRewardState = _loc21_;
         var _loc17_:int = param1.readInt();
         TaoBaoPlanControl.getInstance().m_baodiCount = _loc17_;
         var _loc13_:int = param1.readInt();
         _loc26_ = 0;
         while(_loc26_ < _loc13_)
         {
            _loc18_ = param1.readInt();
            _loc42_.push(_loc18_);
            _loc26_++;
         }
         TaoBaoPlanControl.getInstance().m_proRewardList = _loc42_;
         _loc38_ = ByteArrayUtils.readArrayInfo(param1,2,2);
         TaoBaoPlanControl.getInstance().m_resourceList = _loc38_;
         var _loc10_:int = param1.readInt();
         _loc27_ = 0;
         while(_loc27_ < _loc10_)
         {
            _loc5_ = param1.readShort();
            _loc24_ = param1.readShort();
            _loc22_ = param1.readInt();
            _loc32_.push([_loc5_,_loc24_,_loc22_]);
            _loc27_++;
         }
         TaoBaoPlanControl.getInstance().m_waterList = _loc32_;
         _loc15_[0] = param1.readShort();
         _loc15_[1] = param1.readShort();
         TaoBaoPlanControl.getInstance().m_flowerList = _loc15_;
         var _loc11_:int = param1.readInt();
         _loc29_ = 0;
         while(_loc29_ < _loc11_)
         {
            _loc40_ = param1.readShort();
            _loc30_ = param1.readShort();
            _loc36_.push([_loc40_,_loc30_]);
            _loc29_++;
         }
         TaoBaoPlanControl.getInstance().m_exchList = _loc36_;
         var _loc7_:Array = [];
         var _loc19_:int = param1.readInt();
         _loc31_ = 0;
         while(_loc31_ < _loc19_)
         {
            _loc9_ = param1.readShort();
            _loc41_ = param1.readShort();
            _loc33_ = param1.readShort();
            _loc6_ = param1.readInt();
            _loc20_ = param1.readShort();
            _loc8_ = [];
            _loc4_ = true;
            _loc34_ = 0;
            while(_loc34_ < _loc20_)
            {
               _loc14_ = param1.readUTF();
               _loc8_.push(_loc14_);
               if(_loc4_ && _loc14_ != "")
               {
                  _loc4_ = false;
               }
               _loc34_++;
            }
            _loc35_ = param1.readShort();
            _loc7_.push([_loc9_,_loc41_,_loc33_,_loc6_,_loc8_,_loc35_]);
            if(_loc4_)
            {
               TaoBaoPlanControl.getInstance().clearSoulList(_loc31_ + 1);
            }
            _loc31_++;
         }
         TaoBaoPlanControl.getInstance().m_taskList = _loc7_;
         var _loc43_:Array = [];
         var _loc16_:int = param1.readInt();
         _loc23_ = 0;
         while(_loc23_ < _loc16_)
         {
            _loc3_ = param1.readInt();
            _loc43_.push(_loc3_);
            _loc23_++;
         }
         TaoBaoPlanControl.getInstance().m_selectList = _loc43_;
         TaoBaoPlanControl.getInstance()._isTree = _loc39_ == 1;
         TaoBaoPlanControl.getInstance().m_growVal = _loc12_;
         TaoBaoPlanControl.getInstance().m_joinedPeopleNum = _loc28_;
         TaoBaoPlanControl.getInstance().m_taoziNum = _loc25_;
         TaoBaoPlanControl.getInstance().m_refreshCount = _loc2_;
         TaoBaoPlanControl.getInstance().m_wish = _loc37_;
         TaoBaoPlanControl.getInstance().updatePanel();
         TaoBaoPlanControl.getInstance().updateSelectPanel();
      }
      
      private static function onReceiveProReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Object = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "rewardId":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveTaoBaoProgressReward");
               prompt("领取成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("已领取");
               break;
            case 3:
               _loc3_ = TaoBaoPlanControl.getInstance().getRewardDataById(_loc4_);
               prompt("参与种树人数不足,需要" + int(_loc3_["Num"]) + "人参与才可领取");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveFeed(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:MallData = null;
         var _loc7_:PropBaseData = null;
         var _loc8_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc8_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "itemId":_loc3_,
                  "costnum":_loc6_,
                  "growVal":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveTaoBaoFeedTree");
               prompt("在你的精心呵护下，小树又茁壮成长了几分");
               break;
            case 1:
               if(_loc3_ == 23004)
               {
                  _loc5_ = MallDataControl.getInstance().getMallDataByIndex(1602);
                  _loc7_ = _loc5_.prop;
                  ShopControl.getInstance().openBuyWindow(_loc7_,2,0,_loc5_,true);
               }
               prompt("资源不足");
               break;
            default:
               prompt("失败" + _loc8_);
         }
      }
      
      private static function onReceivePickData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "itemId":_loc3_,
                  "costnum":_loc5_,
                  "growVal":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveTaoBaoPickTools");
               prompt("领取成功");
               break;
            case 1:
               prompt("已经领取了");
               break;
            case 2:
               prompt("背包满");
               break;
            case 3:
               prompt("未到领取时间");
               break;
            default:
               prompt("失败" + _loc6_);
         }
      }
      
      private static function onReceiveLottery(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc10_:int = 0;
         var _loc3_:Array = null;
         var _loc9_:int = param1.readShort();
         if(_loc9_ == 0)
         {
            _loc6_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc5_ = param1.readInt();
            _loc10_ = param1.readInt();
         }
         switch(_loc9_)
         {
            case 0:
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "lotteryId":_loc6_,
                  "rewardItemId":_loc7_,
                  "rewardItemCount":_loc4_,
                  "quality":_loc2_,
                  "wishId":_loc10_,
                  "wishCount":_loc8_,
                  "lotteryCount":_loc5_
               });
               ReportLogUtils.send(_loc3_,"receiveTaoBaoLottery");
               prompt("成功收获");
               break;
            case 1:
               prompt("没有可收获的桃子");
               break;
            case 2:
               TaoBaoPlanControl.getInstance()._alert = true;
               TaoBaoPlanControl.getInstance().updatePanel();
               prompt("设置自选宝物后即可收获桃子");
               break;
            case 3:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc9_);
         }
      }
      
      private static function onReceiveWish(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         TaoBaoPlanControl.getInstance()._alert = false;
         TaoBaoPlanControl.getInstance().updatePanel();
         switch(_loc2_)
         {
            case 0:
               TaoBaoPlanControl.getInstance().closeSelectPanel();
               prompt("设置自选成功");
               break;
            case 1:
               prompt("id不存在");
               break;
            case 2:
               prompt("该奖励已经领取过了");
               break;
            default:
               prompt("失败" + _loc2_);
         }
      }
      
      private static function onReceiveDispatchSoul(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc7_:String = null;
         var _loc2_:Array = null;
         var _loc9_:int = param1.readShort();
         var _loc3_:int = param1.readShort();
         var _loc6_:int = param1.readShort();
         var _loc5_:String = "";
         _loc4_ = 0;
         while(_loc4_ < _loc6_)
         {
            _loc7_ = param1.readUTF();
            _loc5_ = _loc5_ + _loc7_ + ",";
            _loc4_++;
         }
         var _loc8_:int = param1.readShort();
         TaoBaoPlanControl.getInstance()._isClip = false;
         switch(_loc9_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskId":_loc3_,
                  "count":_loc6_,
                  "taskQuality":_loc8_,
                  "specId":_loc5_
               });
               ReportLogUtils.send(_loc2_,"receiveTaoBaoDispatchSoul");
               prompt("派遣武魂成功");
               break;
            case 1:
               prompt("任务id不存在");
               break;
            case 2:
               prompt("派遣采集的武魂数量不足");
               break;
            case 3:
               prompt("该位置已有武魂");
               break;
            case 4:
               prompt("武魂无法被派遣");
               break;
            case 5:
               prompt("派遣已完成");
               break;
            case 6:
               prompt("武魂重复");
               break;
            case 7:
               prompt("武魂不存在");
               break;
            default:
               prompt("失败" + _loc9_);
         }
      }
      
      private static function onReceiveReFreshTask(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               TaoBaoPlanControl.getInstance()._isClip = true;
               prompt("刷新成功");
               break;
            case 1:
               TaoBaoPlanControl.getInstance()._isClip == false;
               prompt("没有刷新次数");
               break;
            case 2:
               TaoBaoPlanControl.getInstance()._isClip == false;
               prompt("没有任务可刷新");
               break;
            default:
               prompt("失败" + _loc2_);
         }
      }
      
      private static function onReceiveTaskReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskId":_loc3_,
                  "taskQuality":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveTaoBaoTaskReward");
               TaoBaoPlanControl.getInstance()._isClip = false;
               prompt("领取成功");
               break;
            case 1:
               prompt("没有该任务id");
               break;
            case 2:
               prompt("奖励已领取");
               break;
            case 3:
               prompt("任务还未完成");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveExch(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "row":_loc3_,
                  "col":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveTaoBaoExch");
               prompt("兑换成功");
               break;
            case 1:
               prompt("桃花不足");
               break;
            case 2:
               prompt("已兑换");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveShanZiReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "success":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveTaoBaoShanzi");
               prompt("领取成功");
               break;
            case 1:
               prompt("未完成");
               break;
            case 2:
               prompt("已经领取过了");
               break;
            case 3:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc3_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

