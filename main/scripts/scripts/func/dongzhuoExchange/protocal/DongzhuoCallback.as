package func.dongzhuoExchange.protocal
{
   import cookie.CacheData;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.ZhouYuActivity.ZhouYuActivityControl;
   import func.dongzhuoExchange.DongzhuoExchangeControl;
   import func.dongzhuoExchange.data.DongzhuoExchangeData;
   import func.driveYearBeast.DriveYearBeastControl;
   import func.summerSea.SummerSeaControl;
   import net.Gateway;
   import newFunc.lvBuActivity.LvBuActivityControl;
   import newFunc.scorpion.scorpionControl;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class DongzhuoCallback
   {
      
      private static var _exchangeArr:Array;
      
      public static var gotReward:int;
      
      public function DongzhuoCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8646,onReceiveData);
         Gateway.register(8648,onExchangeRet);
         Gateway.register(9047,onGetReward);
      }
      
      private static function onReceiveData(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         scorpionControl.getInstance().soulSearchList = [];
         var _loc12_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         _exchangeArr = ByteArrayUtils.readArrayInfo(param1,2,2);
         gotReward = ByteArrayUtilsForRead.readInt(param1);
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         SummerSeaControl.getInstance().m_killRewardList = [];
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc3_ = 0;
         while(_loc3_ < _loc8_)
         {
            _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
            SummerSeaControl.getInstance().m_killRewardList.push(_loc9_);
            _loc3_++;
         }
         var _loc13_:int = param1.readInt();
         var _loc11_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc11_)
         {
            _loc6_ = param1.readInt();
            _loc2_ = param1.readInt();
            scorpionControl.getInstance().soulSearchList[_loc6_] = _loc2_;
            _loc5_++;
         }
         var _loc7_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         DriveYearBeastControl.getInstance().m_finishTime = _loc13_;
         DriveYearBeastControl.getInstance().m_day = _loc7_;
         DriveYearBeastControl.getInstance().m_isFinishExplore = _loc4_;
         DongzhuoExchangeControl.getInstance().receiveExchangeData(_loc12_,_exchangeArr);
         DongzhuoExchangeControl.getInstance().updateExchangeData();
         ZhouYuActivityControl.getInstance().receiveMaterialData(_loc12_,gotReward);
         ZhouYuActivityControl.getInstance().update();
         scorpionControl.getInstance().updatePanel();
         scorpionControl.getInstance().updatePutSoulPanel();
         scorpionControl.getInstance().updateRedot();
         scorpionControl.getInstance().updateLeftTimePanel();
         SummerSeaControl.getInstance().m_killCount = _loc10_;
         SummerSeaControl.getInstance().update();
      }
      
      private static function onExchangeRet(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc4_:DongzhuoExchangeData = null;
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc2_.toString())
         {
            case "0":
               PromptControl.getInstance().autoDestroyTextAtMousePosition("兑换成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "rewardId":_loc5_,
                  "rewardNum":_loc6_
               });
               ReportLogUtils.send(_loc3_,"DongzhuoExchange");
               _loc4_ = DongzhuoExchangeData.getExchangeDataById(_loc5_);
               if(_loc4_.newStoryId != 0)
               {
                  if(LvBuActivityControl.getInstance().checkShowNewStory(_loc4_.newStoryId))
                  {
                     NewStoryModule.getInstance().startStory(_loc4_.newStoryId);
                     CacheData.getInstance().setCacheNewStory("NEWSTORYARRAY",_loc4_.newStoryId);
                     ZhouYuActivityControl.getInstance().showPage(2);
                  }
               }
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("兑换配置不存在");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("兑换次数已达上限");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("材料不够");
               break;
            case "-4":
               PromptControl.getInstance().autoDestroyText("背包或物品每日获得达到上限");
               break;
            case "1":
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case "2":
               PromptControl.getInstance().autoDestroyText("物品不存在");
               break;
            case "3":
               PromptControl.getInstance().autoDestroyText("物品每日获得达到上限");
         }
      }
      
      private static function onGetReward(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "id":_loc4_
               });
               ReportLogUtils.send(_loc3_,"DongzhuoExchange");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("配置不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      public static function getExchangeNumber(param1:int) : int
      {
         var _loc2_:int = 0;
         if(_exchangeArr == null)
         {
            return 0;
         }
         _loc2_ = 1;
         while(_loc2_ <= _exchangeArr.length)
         {
            if(param1 == _loc2_)
            {
               if(_exchangeArr[_loc2_])
               {
                  return _exchangeArr[_loc2_];
               }
            }
            _loc2_++;
         }
         return 0;
      }
   }
}

