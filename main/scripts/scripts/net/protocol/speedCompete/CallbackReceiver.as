package net.protocol.speedCompete
{
   import control.HintTextControl;
   import control.gp.GPControl;
   import data.GameData;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.room.Speed.SpeedListData;
   import ui.room.Speed.SpeedRankControl;
   import ui.room.Speed.SpeedRankData;
   import ui.room.Speed.SpeedRankDataControl;
   import ui.room.Speed.SpeedRankItemData;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "net.protocol.speedCompete.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(28745,receiveSpeedCompeteInfo);
         Gateway.register(28747,receiveSpeedCompeteList);
         Gateway.register(28751,receiveSpeedCompeteFinishCount);
         Gateway.register(28749,receiveSpeedCompeteReward);
         Gateway.register(28758,receiveTopsSpeedBoardList);
         Gateway.register(28760,receiveTopsSpeedHistory);
         Gateway.register(28764,receiveTopsSpeedRewardInfo);
         Gateway.register(28762,receiveTopsSpeedCompeteReward);
      }
      
      private static function receiveSpeedCompeteInfo(param1:ByteArray) : void
      {
         var _loc5_:int = int(param1.readUnsignedInt());
         var _loc4_:int = int(param1.readUnsignedInt());
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc2_:int = int(param1.readUnsignedInt());
         trace("收到兵贵神速自己的最快时间:",_loc5_,"最快时间:",_loc4_,"是否可以获得奖励",_loc3_,"_rewardType",_loc2_);
         SpeedListData.getInstance().setMyInfo(_loc5_,_loc4_,_loc3_,_loc2_);
      }
      
      private static function receiveSpeedCompeteList(param1:ByteArray) : void
      {
         var _loc7_:SpeedRankData = null;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         SpeedRankDataControl.getInstance().clearData();
         var _loc4_:int = int(param1.readUnsignedInt());
         trace("收到兵贵神速排行榜列表:",_loc4_);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            trace("第",_loc6_,"名");
            _loc7_ = readSpeedRankData(param1,_loc6_);
            SpeedRankDataControl.getInstance().pushData(_loc7_);
            _loc6_++;
         }
         var _loc5_:int = int(param1.readUnsignedInt());
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            trace("历时排行第",_loc6_,"名");
            _loc2_ = int(param1.readUnsignedInt());
            _loc3_ = int(param1.readUnsignedInt());
            _loc7_ = readSpeedRankData(param1,0);
            _loc7_.refreshTime = _loc2_;
            _loc7_.secondTime = _loc3_;
            SpeedRankDataControl.getInstance().pushHistory(_loc6_,_loc7_);
            _loc6_++;
         }
         SpeedRankControl.getInstance().refresh();
      }
      
      private static function readSpeedRankData(param1:ByteArray, param2:int) : SpeedRankData
      {
         var _loc6_:int = 0;
         var _loc12_:SpeedRankItemData = null;
         var _loc14_:int = 0;
         var _loc4_:String = null;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc13_:int = 0;
         var _loc21_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:int = 0;
         var _loc15_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:int = 0;
         var _loc17_:int = 0;
         var _loc19_:int = int(param1.readUnsignedInt());
         var _loc18_:int = int(param1.readUnsignedInt());
         var _loc16_:Vector.<SpeedRankItemData> = new Vector.<SpeedRankItemData>();
         _loc6_ = 0;
         while(_loc6_ < _loc18_)
         {
            _loc12_ = new SpeedRankItemData();
            _loc14_ = int(param1.readUnsignedInt());
            _loc4_ = param1.readUTF();
            _loc8_ = int(param1.readUnsignedInt());
            _loc7_ = int(param1.readUnsignedInt());
            _loc5_ = int(param1.readUnsignedInt());
            _loc13_ = int(param1.readUnsignedInt());
            _loc12_.playerId = _loc14_;
            _loc12_.playerName = _loc4_;
            _loc12_.playerSex = _loc8_;
            _loc12_.vip_status = _loc13_;
            _loc21_ = int(param1.readUnsignedInt());
            _loc9_ = 0;
            while(_loc9_ < _loc21_)
            {
               _loc11_ = int(param1.readUnsignedInt());
               _loc15_ = int(param1.readUnsignedInt());
               _loc3_ = int(param1.readUnsignedInt());
               _loc10_ = int(param1.readUnsignedInt());
               _loc17_ = int(param1.readUnsignedInt());
               _loc12_.addOneSoul(_loc11_,_loc15_,_loc3_,_loc10_,_loc17_);
               _loc9_++;
            }
            trace("[",_loc14_,"][",_loc4_,"]time[",_loc19_,"]");
            _loc16_.push(_loc12_);
            _loc6_++;
         }
         return new SpeedRankData(param2,_loc19_,_loc16_);
      }
      
      private static function receiveSpeedCompeteFinishCount(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         GameData.g_comPassList.setPassFinishCount(_loc2_,_loc3_);
      }
      
      private static function receiveSpeedCompeteReward(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("领取失败，没有上周兵贵神速数据");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("领取失败，你已经领取过该奖励");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("领取失败，上周第一名数据不存在");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("领取失败，你上周没有通关过兵贵神速");
               break;
            case 5:
               if(GPControl.getInstance().myGPData.vipLevel >= 5)
               {
                  HintTextControl.getInstance().showMsgById(2506);
                  break;
               }
               HintTextControl.getInstance().showMsgById(2504,GPControl.getInstance().openQuickPayPanel);
         }
         if(_loc2_ >= 10)
         {
            PromptControl.getInstance().debugText("领取第" + (_loc2_ - 10) + "级奖励成功");
         }
      }
      
      private static function receiveTopsSpeedBoardList(param1:ByteArray) : void
      {
         var _loc5_:SpeedRankData = null;
         var _loc4_:int = 0;
         var _loc2_:int = int(param1.readUnsignedInt());
         SpeedRankDataControl.getInstance().clearTopsSpeedBoardData(_loc2_);
         var _loc3_:int = int(param1.readUnsignedInt());
         trace("收到极速模式排行榜列表:",_loc3_);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            trace("第",_loc4_,"名");
            _loc5_ = readSpeedRankData(param1,_loc4_);
            SpeedRankDataControl.getInstance().pushTopsSpeedBoardData(_loc5_,_loc2_);
            _loc4_++;
         }
         SpeedRankControl.getInstance().refresh();
      }
      
      private static function receiveTopsSpeedHistory(param1:ByteArray) : void
      {
         var _loc7_:SpeedRankData = null;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = int(param1.readUnsignedInt());
         var _loc5_:int = int(param1.readUnsignedInt());
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            trace("历时排行第",_loc6_,"名");
            _loc3_ = int(param1.readUnsignedInt());
            _loc4_ = int(param1.readUnsignedInt());
            _loc7_ = readSpeedRankData(param1,0);
            _loc7_.refreshTime = _loc3_;
            _loc7_.secondTime = _loc4_;
            SpeedRankDataControl.getInstance().pushTopsSpeedHistory(_loc6_,_loc7_,_loc2_);
            _loc6_++;
         }
         SpeedRankControl.getInstance().refresh();
      }
      
      private static function receiveTopsSpeedRewardInfo(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         trace("收到极速模式自己的最快时间:",_loc6_,"最快时间:",_loc5_,"是否可以获得奖励",_loc4_,"_rewardType",_loc3_);
         SpeedListData.getInstance().setMyTopsSpeedInfo(_loc2_,_loc6_,_loc5_,_loc4_,_loc3_);
      }
      
      private static function receiveTopsSpeedCompeteReward(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("领取失败，没有极速模式数据");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("领取失败，你已经领取过该奖励");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("领取失败，第一名数据不存在");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("领取失败，你没有通关过极速模式");
               break;
            case 5:
               if(GPControl.getInstance().myGPData.vipLevel >= 5)
               {
                  HintTextControl.getInstance().showMsgById(2506);
                  break;
               }
               HintTextControl.getInstance().showMsgById(2504,GPControl.getInstance().openQuickPayPanel);
         }
         if(_loc2_ >= 10)
         {
            PromptControl.getInstance().debugText("领取第" + (_loc2_ - 10) + "级奖励成功");
         }
      }
   }
}

