package func.shootGame.protocal
{
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.shootGame.ShootGameControl;
   import func.shootGame.data.RewardRecord;
   import func.shootGame.data.ShootGameConfigData;
   import func.shootGame.data.ShootGameData;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class ShootGameCallBack
   {
      
      public function ShootGameCallBack()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8703,receive_shoot_data);
         Gateway.register(8705,receive_shoot_ret);
         Gateway.register(8707,receive_shoot_reward_record);
         Gateway.register(9239,receive_shoot_exchange);
      }
      
      private static function receive_shoot_data(param1:ByteArray) : void
      {
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         ShootGameControl.getInstance().m_exchangeArr = [];
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc11_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc9_ = 0;
         while(_loc9_ < _loc5_)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            ShootGameControl.getInstance().m_exchangeArr[_loc3_] = _loc8_;
            _loc9_++;
         }
         var _loc6_:ShootGameData = ShootGameControl.getInstance().funcData;
         _loc6_.freeTimeLeave = _loc10_;
         _loc6_.myTicket = _loc7_;
         _loc6_.trophyNum = _loc11_;
         _loc6_.spendMoney = _loc2_;
         _loc6_.totalTrophy = _loc4_;
         ShootGameControl.getInstance().updatePanel(1);
         ShootGameControl.getInstance().updateShootShopPanel();
      }
      
      private static function receive_shoot_ret(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:String = "";
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc8_)
         {
            case 0:
               _loc6_ = 0;
               while(_loc6_ < _loc5_)
               {
                  _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
                  ShootGameControl.getInstance().afterShootSuccess(_loc9_);
                  if(ShootGameControl.getInstance().requestType == 2)
                  {
                     ShootGameControl.getInstance().rewardList.push(_loc9_);
                     _loc4_ = _loc4_ + _loc9_ + ",";
                  }
                  else
                  {
                     _loc4_ = _loc9_;
                  }
                  _loc6_++;
               }
               _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "shootType":_loc7_,
                  "rewardId":_loc4_,
                  "reward_val":_loc3_
               });
               ReportLogUtils.send(_loc2_,"ShootReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("您没有蹴鞠次数了，蹴鞠门票（蓝）不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("您没有蹴鞠次数了，蹴鞠门票（金）不足");
               break;
            case 3:
               PromptControl.getInstance().debugText("类型错误");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满，清理背包后再试");
         }
         if(_loc8_ != 0)
         {
            ShootGameControl.getInstance().afterShootFail();
         }
      }
      
      private static function receive_shoot_reward_record_old(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:RewardRecord = null;
         var _loc6_:int = 0;
         _loc6_ = 0;
         var _loc2_:ShootGameData = ShootGameControl.getInstance().funcData;
         _loc2_.bigRewardVec = new Vector.<RewardRecord>();
         _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:Boolean = true;
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _loc5_ = receiveRewardRecord(param1);
            receivePlayerFashion(param1,_loc5_.playerData);
            _loc2_.bigRewardVec.push(_loc5_);
            _loc7_++;
         }
         _loc2_.rewardRecordVec = new Vector.<RewardRecord>();
         _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc2_.rewardRecordVec.push(receiveRewardRecord(param1));
            _loc6_++;
         }
         _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = receiveRewardRecord(param1);
            receivePlayerFashion(param1,_loc5_.playerData);
            _loc3_.push(_loc5_);
            _loc6_++;
         }
         _loc2_.firstBigRewardArr = _loc3_;
         ShootGameControl.getInstance().updatePanel(2);
         ShootGameControl.getInstance().updatePanel(1);
      }
      
      private static function receive_shoot_reward_record(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc8_:String = null;
         var _loc6_:int = 0;
         var _loc9_:Array = null;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc4_:int = 0;
         ShootGameControl.getInstance().rankList = [];
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc8_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc9_ = [];
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = 0;
            while(_loc7_ < _loc3_)
            {
               _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc9_.push([_loc10_,_loc4_]);
               _loc7_++;
            }
            ShootGameControl.getInstance().rankList.push([_loc8_,_loc6_,_loc9_]);
            _loc9_ = [];
            _loc5_++;
         }
         ShootGameControl.getInstance().updatePanel(1);
      }
      
      private static function receiveRewardRecord(param1:ByteArray) : RewardRecord
      {
         var _loc6_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc7_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:RewardRecord = new RewardRecord();
         _loc4_.name = _loc7_;
         _loc4_.rewardId = _loc5_;
         _loc4_.goldVal = _loc3_;
         _loc4_.playerData.id = _loc2_;
         if(ShootGameConfigData.getInstance().getItem(_loc5_) == null)
         {
            _loc4_.rewardId = 2;
         }
         return _loc4_;
      }
      
      private static function receivePlayerFashion(param1:ByteArray, param2:PlayerData) : void
      {
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            param2.updateAttr(_loc3_,_loc4_);
            _loc6_++;
         }
      }
      
      private static function receive_shoot_exchange(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int;
         switch(_loc5_ = int(ByteArrayUtilsForRead.readInt(param1)))
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "shootShopExchangeId":_loc3_,
                  "shootShopExchangeNum":_loc4_
               });
               ReportLogUtils.send(_loc2_,"ShootReward");
               PromptControl.getInstance().autoDestroyText("兑换成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("道具不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("兑换次数已达上限");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
   }
}

