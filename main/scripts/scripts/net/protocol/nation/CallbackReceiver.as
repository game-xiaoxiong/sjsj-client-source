package net.protocol.nation
{
   import control.HintTextControl;
   import control.gp.GPControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import func.kingdom.KingdomModule;
   import func.mission.MissionModule;
   import func.nation.UnitedNationsModule;
   import func.nation.UnitedNationsXMLData;
   import func.nation.build.UnitedNationsContributeInfo;
   import func.nation.build.UnitedNationsDonateInfo;
   import func.nation.hall.OneGoldenRankInfo;
   import func.nation.hall.OneNormalRankInfo;
   import func.nation.invest.NationInvestControl;
   import func.nation.invest.NationInvestDataControl;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.protocal.SportSend;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "net.protocol.nation";
      
      private static var firstReceive:Boolean = false;
      
      private static var investData:NationInvestDataControl = NationInvestDataControl.getInstance();
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8237,receivePrivateInfo);
         Gateway.register(8239,receiveTotalInfo);
         Gateway.register(8241,receiveEnterRes);
         Gateway.register(8243,receiveRewardRes);
         Gateway.register(8245,receiveDonateRes);
         Gateway.register(8249,receiveBuyRes);
         Gateway.register(8247,receiveContribute);
         Gateway.register(8251,receiveDonateInfo);
         Gateway.register(8253,receiveLotteryRes);
         Gateway.register(8259,receiveRankRewardResult);
         Gateway.register(8255,receiveNationRankInfo);
         Gateway.register(8257,receiveNationLastRankInfo);
         Gateway.register(8261,receiveInvestInfo);
         Gateway.register(8265,receiveInvestGetRes);
         Gateway.register(8263,receiveInvestSetRes);
         Gateway.register(8267,receiveChargeInfo);
         Gateway.register(8269,receiveChargeGetRes);
         Gateway.register(8439,receiveOldBagRes);
      }
      
      private static function receivePrivateInfo(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc2_-- > 0)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            UnitedNationsModule.getInstance().setPriData(_loc3_,_loc4_);
         }
         _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc2_-- > 0)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            UnitedNationsModule.getInstance().reputation[_loc3_] = _loc4_;
         }
         _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc2_-- > 0)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
         UnitedNationsModule.getInstance().refresh();
         UnitedNationsModule.getInstance().caculateLevel();
         UnitedNationsModule.getInstance().readyToOpenPanel();
      }
      
      private static function receiveTotalInfo(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc2_-- > 0)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            UnitedNationsModule.getInstance().population[_loc3_] = _loc4_;
         }
         _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc2_-- > 0)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            UnitedNationsModule.getInstance().last_week_population[_loc3_] = _loc4_;
         }
         _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc2_-- > 0)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
      }
      
      private static function receiveEnterRes(param1:ByteArray) : void
      {
         var _str:String;
         var _prop:PropBaseData;
         var msg:ByteArray = param1;
         var onTip:* = function():void
         {
            var _loc2_:String = null;
            _loc2_ = _str + "欢迎你，送你一个武运健儿礼包";
            var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"成功加入",3);
            _loc1_.yesLabel = "确认";
            _loc1_.pustProp(_prop);
            PromptWindowControl.getInstance().prompt(_loc1_);
         };
         var realRequestReward:* = function():void
         {
            SportSend.requestGetAttendReward();
            SportSend.requestSportsAttendInfo();
         };
         var _id:int = int(ByteArrayUtilsForRead.readShort(msg));
         var _ret:int = int(ByteArrayUtilsForRead.readShort(msg));
         if(_id == 0)
         {
            _id = int(UnitedNationsModule.getInstance().priData[1]);
         }
         _prop = GameData.g_propList.getProp(18492);
         switch(_id - 1)
         {
            case 0:
               _str = "魏国";
               break;
            case 1:
               _str = "蜀国";
               break;
            case 2:
               _str = "吴国";
               break;
            case 3:
               _str = "群雄";
         }
         switch(_ret)
         {
            case 0:
               UnitedNationsModule.getInstance().priData[1] = _id;
               realRequestReward();
               SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":1});
               SportGameThirdControl.getInstance().updatePanel(1);
               PromptControl.getInstance().autoDestroyText("成功加入国家");
               KingdomModule.getInstance().update();
               break;
            case 1:
               realRequestReward();
               SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":1});
               SportGameThirdControl.getInstance().updatePanel(1);
               PromptControl.getInstance().autoDestroyText("你已经是" + _str + "一员了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("本周你已经换过国籍了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("铜币或元宝不足");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("要加入的国家不存在");
               break;
            case 11:
               PromptControl.getInstance().autoDestroyText("武运会只有一次加入机会，您已用");
         }
      }
      
      private static function receiveRewardRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_ - 1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("未达到对应等级的声望值");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("该奖励你已经领取过了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
      
      private static function receiveDonateRes(param1:ByteArray) : void
      {
         var _loc2_:UnitedNationsDonateInfo = null;
         var _loc4_:String = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int;
         switch(_loc5_ = int(ByteArrayUtilsForRead.readShort(param1)))
         {
            case 0:
               _loc2_ = UnitedNationsXMLData.getInstance().getDonateDataById(_loc3_);
               _loc4_ = "捐献成功  " + UnitedNationsXMLData.getInstance().getHonorDescribeByDonateInfo(_loc2_,1);
               PromptControl.getInstance().autoDestroyText(_loc4_);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("贡献物品不够");
         }
      }
      
      private static function receiveBuyRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("购买成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未达到所需声望等级");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("铜币不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            case 4:
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("今天购买次数已达上限");
         }
      }
      
      private static function receiveContribute(param1:ByteArray) : void
      {
         var _loc4_:UnitedNationsContributeInfo = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:UnitedNationsContributeInfo = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:Vector.<UnitedNationsContributeInfo> = new Vector.<UnitedNationsContributeInfo>();
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc2_ = UnitedNationsXMLData.getInstance().getContributeDataById(_loc9_);
            if(_loc2_.subTask.state != 1 && _loc10_ == 1)
            {
               _loc4_ = _loc2_;
            }
            trace(_loc9_,_loc8_);
            _loc2_.subTask.state = _loc10_;
            _loc2_.subTask.progress = _loc5_;
            _loc6_.push(_loc2_);
            _loc7_++;
         }
         _loc6_.sort(compareContribute);
         UnitedNationsModule.getInstance().receiveContributeVec(_loc6_);
         if(_loc4_ && firstReceive)
         {
            MissionModule.getInstance().showNationTaskInfo(_loc4_.subTask.describe,UnitedNationsXMLData.getInstance().getHonorDescribeByContributeInfo(_loc4_,true));
         }
         firstReceive = true;
      }
      
      private static function compareContribute(param1:UnitedNationsContributeInfo, param2:UnitedNationsContributeInfo) : int
      {
         if(param1.subTask.state == param2.subTask.state)
         {
            return param1.addPop - param2.addPop;
         }
         if(param1.subTask.state == 1)
         {
            return 1;
         }
         return -1;
      }
      
      private static function receiveDonateInfo(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:UnitedNationsDonateInfo = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:Vector.<UnitedNationsDonateInfo> = new Vector.<UnitedNationsDonateInfo>();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc2_ = UnitedNationsXMLData.getInstance().getDonateDataById(_loc6_);
            if(_loc2_)
            {
               _loc2_.state = _loc7_;
            }
            _loc4_.push(_loc2_);
            _loc5_++;
         }
         _loc4_.sort(compareDonate);
         UnitedNationsModule.getInstance().receiveDonateVec(_loc4_);
      }
      
      private static function compareDonate(param1:UnitedNationsDonateInfo, param2:UnitedNationsDonateInfo) : int
      {
         if(param1.state == param2.state)
         {
            return param1.addPop - param2.addPop;
         }
         if(param1.state > 0)
         {
            return 1;
         }
         return -1;
      }
      
      private static function receiveLotteryRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               UnitedNationsModule.getInstance().lotteryResult = _loc2_;
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("背包空间不足");
               UnitedNationsModule.getInstance().lotteryResult = -1;
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("抽奖剩余次数不够");
               UnitedNationsModule.getInstance().lotteryResult = -1;
         }
         UnitedNationsModule.getInstance().refresh(7);
      }
      
      private static function receiveRankRewardResult(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("本周已领取过奖励");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("贡献值未达到要求，无法领取该奖励");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("您上周没有加入国家");
               break;
            case 5:
               if(GPControl.getInstance().myGPData.vipLevel >= 5)
               {
                  HintTextControl.getInstance().showMsgById(2506);
               }
               else
               {
                  HintTextControl.getInstance().showMsgById(2504,GPControl.getInstance().openQuickPayPanel);
               }
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("您上周没有在本国做出贡献");
         }
      }
      
      private static function receiveNationRankInfo(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:OneNormalRankInfo = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:Vector.<OneNormalRankInfo> = new Vector.<OneNormalRankInfo>();
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc6_ = new OneNormalRankInfo();
            _loc6_.rank = ByteArrayUtilsForRead.readShort(param1);
            _loc6_.account = ByteArrayUtilsForRead.readUTF(param1);
            _loc6_.name = ByteArrayUtilsForRead.readUTF(param1);
            _loc6_.contribute = ByteArrayUtilsForRead.readUnsignedInt(param1);
            _loc6_.vipStatus = ByteArrayUtilsForRead.readInt(param1);
            _loc3_.push(_loc6_);
            _loc5_++;
         }
         UnitedNationsModule.getInstance().receiveCurrentMax(_loc4_);
         UnitedNationsModule.getInstance().receiveNormalRankInfo(_loc3_);
      }
      
      private static function receiveNationLastRankInfo(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc7_:OneGoldenRankInfo = null;
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc10_:int = 0;
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:Vector.<OneGoldenRankInfo> = new Vector.<OneGoldenRankInfo>();
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = new OneGoldenRankInfo();
            _loc7_.nation = ByteArrayUtilsForRead.readShort(param1);
            _loc7_.playerData.account = ByteArrayUtilsForRead.readUTF(param1);
            _loc7_.playerData.name = ByteArrayUtilsForRead.readUTF(param1);
            _loc7_.contribute = ByteArrayUtilsForRead.readUnsignedInt(param1);
            _loc7_.playerData.vipStatus = ByteArrayUtilsForRead.readInt(param1);
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = 0;
            while(_loc8_ < _loc2_)
            {
               _loc4_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
               _loc10_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
               _loc7_.playerData.updateAttr(_loc4_,_loc10_);
               _loc8_++;
            }
            _loc3_.push(_loc7_);
            _loc6_++;
         }
         _loc3_.sort(sortByContribute);
         UnitedNationsModule.getInstance().receiveLastWeekInfo(_loc9_,_loc5_);
         UnitedNationsModule.getInstance().receiveGoldenRankInfo(_loc3_);
      }
      
      private static function sortByContribute(param1:OneGoldenRankInfo, param2:OneGoldenRankInfo) : int
      {
         return param2.contribute - param1.contribute;
      }
      
      private static function receiveInvestInfo(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = int(param1.readUnsignedShort());
         if(_loc2_ == 1)
         {
            investData.has_invested = true;
            _loc4_ = param1.readInt();
            while(_loc4_-- > 0)
            {
               _loc6_ = param1.readUnsignedShort() / 10;
               _loc7_ = int(param1.readUnsignedShort());
               investData.reward_info[_loc6_] = _loc7_;
            }
            _loc3_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            investData.iIs_Old_new = _loc3_;
            _loc5_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            investData.iBagStage = _loc5_;
         }
         else
         {
            investData.resetNationData();
            investData.iIs_Old_new = 1;
         }
         NationInvestControl.getInstance().refresh();
      }
      
      private static function receiveInvestSetRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedShort());
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("投资成功");
               investData.charge_invested = true;
               investData.has_invested = true;
               NationInvestControl.getInstance().refresh();
               NationInvestControl.getInstance().onShowGetReturn();
               NationInvestControl.getInstance().updatePanelAfter();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("亲，你已经投资过了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("元宝不足");
         }
      }
      
      private static function receiveInvestGetRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedInt());
         var _loc3_:int = int(param1.readUnsignedShort());
         NationInvestControl.getInstance().refresh();
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               investData.reward_info[int(_loc2_ / 10)] = 1;
               NationInvestControl.getInstance().refresh();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText(_loc2_ + "的奖励你已经领取过了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("亲，你的元宝已达上限，太有钱了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("亲， 你还未参与国家投资项目");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("亲，你的最大武魂等级还未达到要求");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("亲，背包已经满了，请整理背包再来哦");
         }
      }
      
      private static function receiveChargeInfo(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedShort());
         if(_loc2_ == 1)
         {
            investData.charge_invested = true;
            investData.total_output = param1.readUnsignedInt();
            investData.total_charge = param1.readUnsignedInt();
            investData.total_get = param1.readUnsignedInt();
         }
         else
         {
            investData.resetChargeData();
         }
         NationInvestControl.getInstance().refresh();
      }
      
      private static function receiveChargeGetRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedShort());
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               Send.requestChargeInvestInfo();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("亲， 你还未参与充值投资项目");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("亲，奖励只有周六、周日才可以领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("亲，你的元宝已达上限，太有钱了");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("没钱可领T_T");
         }
      }
      
      private static function receiveOldBagRes(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               if(investData != null)
               {
                  investData.iBagStage = 1;
                  NationInvestControl.getInstance().refresh();
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("亲， 你不能领取");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("亲，你已经领取过了哦");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("亲，背包已经满了，请整理背包再来哦");
         }
      }
   }
}

