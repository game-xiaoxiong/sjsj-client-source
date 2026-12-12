package net.protocol.arenapk
{
   import control.compete.CompeteChannelDataControl;
   import control.room.RoomControl;
   import flash.utils.ByteArray;
   import func.areavote.AreaVoteControll;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.room.arena.ArenaController;
   import utils.ByteArrayUtilsForRead;
   import utils.DateManage;
   
   public class ArenaPKCallback
   {
      
      public function ArenaPKCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8597,onEnterArena);
         Gateway.register(8599,onApplyRet);
         Gateway.register(8594,onArenaData);
         Gateway.register(6670,onAreaRankingData);
         Gateway.register(8596,onEnterArenaRoomRet);
         Gateway.register(8600,onReward);
         Gateway.register(8602,onKillNum);
      }
      
      public static function onEnterArena(param1:ByteArray) : void
      {
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = DateManage.getInstance().getPassedMinSecByTime(_loc3_ * 1000) / 1000;
         RoomControl.getInstance().receiveStartMatch(-_loc2_,_loc4_);
      }
      
      public static function onApplyRet(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case -1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("没有该擂台");
               break;
            case -3:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("只有观众才能抢擂挑战擂主");
               break;
            case -4:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("你已经报过名了请稍等");
               break;
            case -5:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("还没开始抢擂，请稍等");
               break;
            case 0:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("抢擂成功，请准备");
               break;
            case -100:
               PromptControl.getInstance().autoDestroyTextAtMousePosition(CompeteChannelDataControl.getInstance().getChannelInfo(CompeteChannelDataControl.ROOM_ARENA_TYPE_ARR[4]));
         }
      }
      
      public static function onArenaData(param1:ByteArray) : void
      {
         var _loc12_:int = 0;
         var _loc10_:int = 0;
         var _loc4_:int = 0;
         var _loc11_:int = 0;
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         ArenaController.instance.onSetArenaData(_loc8_,_loc9_,_loc3_);
         AreaVoteControll.instance.m_winCountList = [];
         AreaVoteControll.instance.m_weekBoxoxGetState = [];
         AreaVoteControll.instance.m_rewardGetState = [];
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         i = 0;
         while(i < _loc5_)
         {
            _loc12_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
            AreaVoteControll.instance.m_winCountList[_loc12_] = _loc10_;
            i = Number(i) + 1;
         }
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         i = 0;
         while(i < _loc6_)
         {
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            AreaVoteControll.instance.m_weekBoxoxGetState.push(_loc4_);
            i = Number(i) + 1;
         }
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         i = 0;
         while(i < _loc2_)
         {
            _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
            AreaVoteControll.instance.m_rewardGetState.push(_loc11_);
            i = Number(i) + 1;
         }
         AreaVoteControll.instance.m_currentOpen = _loc7_;
         AreaVoteControll.instance.onUpdateData();
         AreaVoteControll.instance.updateAreaVoteRankPanel();
      }
      
      public static function onAreaRankingData(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         AreaVoteControll.instance.m_areaRankingList = [];
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         i = 0;
         while(i < _loc2_)
         {
            _loc3_ = [];
            _loc6_ = int(_loc3_.push(ByteArrayUtilsForRead.readInt(param1)));
            _loc4_ = _loc3_.push(ByteArrayUtilsForRead.readUTF(param1));
            _loc5_ = int(_loc3_.push(ByteArrayUtilsForRead.readInt(param1)));
            _loc9_ = int(_loc3_.push(ByteArrayUtilsForRead.readInt(param1)));
            _loc7_ = int(_loc3_.push(ByteArrayUtilsForRead.readInt(param1)));
            AreaVoteControll.instance.m_areaRankingList.push(_loc3_);
            i = Number(i) + 1;
         }
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         AreaVoteControll.instance.m_myRankId = _loc8_;
         AreaVoteControll.instance.updateAreaVoteRankPanel();
      }
      
      public static function onEnterArenaRoomRet(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case -1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("没有这个擂台");
               break;
            case -2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("已经在房间内了");
               break;
            case -3:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("初始化房主失败");
               break;
            case 0:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("进入战斗场景战斗");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("进入战斗场景观战");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("你是擂主，请等别人来挑战");
               break;
            case -100:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("没到开放时间哦");
         }
      }
      
      public static function onReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readByte(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         ArenaController.instance.onShowReward(_loc2_,_loc4_,_loc3_);
      }
      
      public static function onKillNum(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         ArenaController.instance.onSetKillNum(_loc2_);
      }
   }
}

