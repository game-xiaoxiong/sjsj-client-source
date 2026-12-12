package func.zhenZhangLiao
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.driveYearBeast.DriveYearBeastControl;
   import func.newOrbment.NewOrbmentControl;
   import func.stormSoonCome.StormSoonComeControl;
   import net.Gateway;
   import newFunc.scorpion.scorpionControl;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class ZhenZhangLiaoCallback
   {
      
      public function ZhenZhangLiaoCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30903,receiveAllData);
         Gateway.register(30905,receiveReward);
         Gateway.register(30907,receivePay);
         Gateway.register(30977,receiveExchange);
         Gateway.register(30993,receiveHitReward);
         Gateway.register(9482,receiveSkillRecommend);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc18_:int = 0;
         var _loc22_:int = 0;
         var _loc21_:int = 0;
         var _loc20_:int = 0;
         var _loc23_:int = 0;
         var _loc27_:int = 0;
         var _loc28_:int = 0;
         var _loc25_:int = 0;
         _loc20_ = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc29_:Array = [];
         var _loc17_:Array = [];
         var _loc6_:Array = [];
         var _loc11_:int = param1.readInt();
         var _loc12_:int = param1.readInt();
         _loc18_ = 0;
         while(_loc18_ < _loc12_)
         {
            _loc22_ = param1.readInt();
            _loc21_ = param1.readInt();
            _loc29_.push([_loc22_,_loc21_]);
            _loc18_++;
         }
         var _loc9_:int = param1.readInt();
         _loc20_ = 0;
         while(_loc20_ < _loc9_)
         {
            _loc23_ = param1.readInt();
            _loc27_ = param1.readInt();
            _loc17_.push([_loc23_,_loc27_]);
            _loc20_++;
         }
         var _loc10_:int = param1.readInt();
         _loc28_ = 0;
         while(_loc28_ < _loc10_)
         {
            _loc25_ = param1.readInt();
            _loc6_.push(_loc25_);
            _loc28_++;
         }
         var _loc14_:int = param1.readInt();
         var _loc13_:int = param1.readInt();
         _loc20_ = 0;
         while(_loc20_ < _loc13_)
         {
            _loc7_ = param1.readInt();
            _loc4_ = param1.readInt();
            scorpionControl.getInstance().soulSearchList[_loc7_] = _loc4_;
            _loc20_++;
         }
         var _loc24_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc19_:int = param1.readShort();
         var _loc26_:int = param1.readShort();
         var _loc8_:int = param1.readShort();
         var _loc16_:int = param1.readInt();
         var _loc3_:int = param1.readShort();
         var _loc2_:int = param1.readShort();
         var _loc30_:int = param1.readShort();
         var _loc15_:int = param1.readInt();
         ZhenZhangLiaoControl.getInstance().m_deltaTime = 0;
         ZhenZhangLiaoControl.getInstance().m_progress = _loc11_;
         ZhenZhangLiaoControl.getInstance().m_progress2 = _loc16_;
         ZhenZhangLiaoControl.getInstance().m_rewardState1 = _loc3_;
         ZhenZhangLiaoControl.getInstance().m_rewardState2 = _loc2_;
         ZhenZhangLiaoControl.getInstance().m_materialArr = _loc29_;
         ZhenZhangLiaoControl.getInstance().m_exchangeArr = _loc17_;
         ZhenZhangLiaoControl.getInstance().m_proRewardArr = _loc6_;
         StormSoonComeControl.getInstance().receiveExchangeData(_loc29_,_loc17_,_loc6_);
         ZhenZhangLiaoControl.getInstance().m_totalSignCount = _loc19_;
         ZhenZhangLiaoControl.getInstance().m_signReward = _loc26_;
         ZhenZhangLiaoControl.getInstance().m_canSignToday = _loc8_;
         ZhenZhangLiaoControl.getInstance().m_duanZaoCount = _loc30_;
         ZhenZhangLiaoControl.getInstance().m_duanzaoEndTime = _loc15_;
         ZhenZhangLiaoControl.getInstance().updatePanel();
         DriveYearBeastControl.getInstance().m_finishTime = _loc14_;
         DriveYearBeastControl.getInstance().m_day = _loc24_;
         DriveYearBeastControl.getInstance().m_isFinishExplore = _loc5_;
         scorpionControl.getInstance().updatePutSoulPanel();
         scorpionControl.getInstance().updateLeftTimePanel();
         ZhenZhangLiaoControl.getInstance().updateBowForgePanel();
      }
      
      private static function receiveReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "rewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveStormSoon");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("进度未完成");
               break;
            case 3:
               prompt("已领取");
               break;
            case 4:
               prompt("背包满");
         }
      }
      
      private static function receivePay(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               prompt("续灯成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "costId":_loc3_,
                  "costNums":_loc5_,
                  "progress":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveStormSoon");
               ZhenZhangLiaoControl.getInstance().updateCommitPanel();
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("道具不足");
               break;
            case 3:
               prompt("进度已满");
         }
      }
      
      private static function receiveExchange(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("兑换成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "exchangeId":_loc3_,
                  "exchangeNums":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveStormSoon");
               break;
            case 1:
               prompt("物品不存在");
               break;
            case 2:
               prompt("兑换次数已达上限");
               break;
            case 3:
               prompt("资源不足");
               break;
            case 4:
               prompt("背包满");
         }
      }
      
      private static function receiveHitReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("锻造成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "isHit":_loc3_,
                  "duanZaoCountToday":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveStormSoon");
               ZhenZhangLiaoControl.getInstance().updatePanel();
               break;
            case 1:
               prompt("今日奖励锻造次数已用完");
               break;
            case 2:
               prompt("锻造冷却中");
               break;
            case 3:
               prompt("背包满");
         }
      }
      
      private static function receiveSkillRecommend(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc12_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         _loc12_ = 0;
         var _loc8_:Array = [];
         var _loc5_:Array = [];
         var _loc9_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc13_:int = param1.readInt();
         var _loc11_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc11_)
         {
            _loc2_ = param1.readInt();
            _loc12_ = param1.readInt();
            _loc8_.push([_loc2_,_loc12_]);
            _loc4_++;
         }
         var _loc10_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc10_)
         {
            _loc3_ = param1.readInt();
            _loc12_ = param1.readInt();
            _loc5_.push([_loc3_,_loc12_]);
            _loc7_++;
         }
         if(_loc6_ == 1)
         {
            SoulSkillControl.getInstance().updateSkillRecommend(_loc9_,_loc6_,_loc8_,_loc5_);
         }
         else if(_loc6_ == 2)
         {
            NewOrbmentControl.getInstance().updateSkillRecommend(_loc9_,_loc6_,_loc8_,_loc5_);
         }
         ZhenZhangLiaoControl.getInstance().setSkillRecommendCached(_loc9_ + "_" + _loc6_ + "_" + _loc13_,[_loc8_,_loc5_]);
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

