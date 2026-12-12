package net.protocol.soulWalked
{
   import control.AchieveRewardControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import func.soulWalked.SoulWalkedControl;
   import func.soulWalked.WalkedData;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5745,receiveSoulWalkedInfo);
         Gateway.register(5747,receiveSoulWalkedSelect);
         Gateway.register(5749,receiveSoulWalkedExchange);
         Gateway.register(8888,receiveSoulWalkedReset);
      }
      
      private static function receiveSoulWalkedInfo(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc16_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:int = 0;
         var _loc15_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc9_:Array = null;
         var _loc4_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         if(_loc7_ != SoulWalkedControl.getInstance().planId)
         {
            SoulWalkedControl.getInstance().updateWalkedExchangeCFG(_loc7_);
         }
         var _loc12_:int = param1.readInt();
         var _loc2_:WalkedData = null;
         _loc3_ = 0;
         while(_loc3_ < _loc12_)
         {
            _loc2_ = SoulWalkedControl.getInstance().getWalkedData(_loc3_ + 1);
            _loc16_ = param1.readInt();
            if(_loc16_ == 1)
            {
               _loc8_ = param1.readInt();
               _loc11_ = param1.readInt();
               _loc15_ = param1.readInt();
               _loc13_ = param1.readInt();
               _loc14_ = param1.readInt();
               _loc9_ = [];
               _loc4_ = 0;
               while(_loc4_ < _loc14_)
               {
                  _loc10_ = param1.readInt();
                  _loc6_ = param1.readInt();
                  _loc9_[_loc10_] = _loc6_;
                  _loc4_++;
               }
            }
            if(_loc2_)
            {
               _loc2_.isActive = _loc16_ == 1;
               _loc2_.updateWalkedData(_loc15_,_loc11_,_loc8_,_loc13_,_loc9_);
            }
            _loc3_++;
         }
         if(_loc5_ == 1)
         {
            TopButtonControl.getInstance().addDynamicBtn(70);
            SoulWalkedControl.getInstance().updateWalkedPanel();
         }
         else
         {
            TopButtonControl.getInstance().removeDynamicButton(70);
         }
         SoulWalkedControl.getInstance().showIcon = _loc5_ == 1;
         SoulWalkedControl.getInstance().updateReadRedot();
      }
      
      private static function receiveSoulWalkedSelect(param1:ByteArray) : void
      {
         var _loc6_:PropBaseData = null;
         var _loc2_:Array = null;
         var _loc7_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         switch(_loc7_)
         {
            case 0:
               _loc6_ = GameData.g_propList.getProp(_loc4_);
               if(_loc3_ == 1)
               {
                  SoulWalkedControl.getInstance().openWalkedPanel();
               }
               else
               {
                  SoulWalkedControl.getInstance().updateActiveData(_loc3_);
               }
               SoulWalkedControl.getInstance().closeSelectPanel();
               if(_loc6_ != null)
               {
                  prompt("开启成功，获得" + _loc6_.name);
                  AchieveRewardControl.getInstance().openOneInfoPanel(_loc6_);
               }
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soulId":_loc4_,
                  "mainType":_loc3_,
                  "planId":_loc5_,
                  "ret":_loc7_
               });
               ReportLogUtils.send(_loc2_,"openWalkedPlan");
               break;
            case 1:
               prompt("选择武魂有误");
               break;
            case 2:
               prompt("上个保送计划还未有开启");
               break;
            case 3:
               prompt("已经开启该计划了");
               break;
            case 4:
               prompt("背包已满");
               break;
            case 5:
               prompt("元宝不足");
               break;
            case 6:
               prompt("购买失败");
               break;
            default:
               prompt("开启失败" + _loc7_);
         }
      }
      
      private static function receiveSoulWalkedExchange(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("领取奖励成功");
               SoulWalkedControl.getInstance().updateWalkedChannelData();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "exchangeId":_loc3_,
                  "ret":_loc4_
               });
               ReportLogUtils.send(_loc2_,"walkedPlanExchange");
               break;
            case 1:
               prompt("没有该奖励");
               break;
            case 2:
               prompt("计划未开启");
               break;
            case 3:
               prompt("未达到开启天数");
               break;
            case 4:
               prompt("已兑换过该奖励");
               break;
            case 5:
               prompt("兑换道具不足");
               break;
            case 6:
               prompt("背包已满");
               break;
            default:
               prompt("领取奖励成功" + _loc4_);
         }
      }
      
      private static function receiveSoulWalkedReset(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("重置成功");
               SoulWalkedControl.getInstance().updateWalkedChannelData();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "oldPanId":_loc3_,
                  "newPlanId":_loc4_,
                  "ret":_loc5_
               });
               ReportLogUtils.send(_loc2_,"walkedPlanReset");
               SoulWalkedControl.getInstance().planId = _loc4_;
               SoulWalkedControl.getInstance().updateWalkedExchangeCFG(_loc4_);
               SoulWalkedControl.getInstance().initWalkedPanel();
               SoulWalkedControl.getInstance().closeWalkedPanel();
               if(_loc4_ < 6)
               {
                  SoulWalkedControl.getInstance().openSelectPanel();
               }
               else
               {
                  SoulWalkedControl.getInstance().closeSelectPanel();
                  SoulWalkedControl.getInstance().openWalkedPanel();
               }
               break;
            case 1:
               prompt("不需要重置");
               break;
            default:
               prompt("重置失败" + _loc5_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

