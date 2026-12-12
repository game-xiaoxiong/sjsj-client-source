package net.protocol.newTask
{
   import cfg.Global;
   import control.room.RoomControl;
   import data.Adventure.AdventureModel;
   import event.GameEvent;
   import flash.utils.ByteArray;
   import func.mission.DataMissionControl;
   import func.mission.MissionData;
   import func.mission.MissionLine;
   import func.mission.MissionModule;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1571,onGetMissionList);
         Gateway.register(1573,onCommitMission);
         Gateway.register(1575,onReceiveOpenFunction);
         Gateway.register(539,onGradualOpen);
         Gateway.register(1581,receiveLineFinish);
         Gateway.register(1580,receiveLineFinishList);
      }
      
      public static function onGetMissionList(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:MissionData = null;
         var _loc15_:int = 0;
         var _loc10_:int = 0;
         var _loc7_:MissionLine = null;
         var _loc17_:int = 0;
         var _loc2_:int = 0;
         var _loc12_:int = 0;
         var _loc16_:int = 0;
         var _loc9_:int = 0;
         var _loc13_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc11_:Array = [];
         var _loc14_:Array = [];
         var _loc8_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc15_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc3_ = DataMissionControl.getInstance().getMissionData(_loc10_);
            if(!_loc3_)
            {
               PromptControl.getInstance().debugText("missionId:" + _loc10_ + "不存在");
            }
            _loc3_.lineId = _loc15_;
            _loc7_ = DataMissionControl.getInstance().getMissionLine(_loc15_);
            if(!_loc7_ || _loc7_.taskCond[0] != 3)
            {
               _loc11_.push(_loc10_);
            }
            else
            {
               _loc14_.push(_loc10_);
            }
            _loc17_ = int(ByteArrayUtilsForRead.readInt(param1));
            if(_loc17_ == 1)
            {
               _loc3_.state = 2;
               if(_loc3_.preState != 2)
               {
                  MissionModule.getInstance().showTaskInfo(_loc10_);
                  Global.g_LocalEvents.dispatchEvent(new GameEvent("GUIDE_MISSION_COMPLETE",_loc10_));
               }
            }
            else
            {
               _loc3_.state = 1;
               if(_loc3_.preState != 1)
               {
                  if(_loc3_.subTaskVec[0].type == 7 || _loc3_.subTaskVec[0].type == 8)
                  {
                     _loc2_ = RoomControl.getInstance().checkCurrentType();
                     if(!RoomControl.getInstance().isInRoom && RoomControl.getInstance().stateData.isRoomOpen && (_loc2_ == 1 || _loc2_ == 2))
                     {
                        _loc8_ = _loc3_.subTaskVec[0].content;
                     }
                  }
               }
            }
            _loc12_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = 0;
            while(_loc6_ < _loc12_)
            {
               _loc16_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc13_ = int(ByteArrayUtilsForRead.readInt(param1));
               if(_loc3_.subTaskVec[_loc6_].id == _loc16_)
               {
                  _loc3_.subTaskVec[_loc6_].progress = _loc13_;
                  _loc3_.subTaskVec[_loc6_].state = _loc9_;
               }
               if(_loc3_.state == 2)
               {
                  _loc3_.subTaskVec[_loc6_].state = 1;
               }
               _loc6_++;
            }
            _loc5_++;
         }
         MissionModule.getInstance().receiveTaskArr(_loc11_,_loc14_);
         if(_loc8_ != 0)
         {
            AdventureModel.getInstance().forceSetTargetByPassId(_loc8_);
            Global.g_LocalEvents.dispatchEvent(new GameEvent("ADVENTURE_TARGET_CHANGE"));
         }
         Global.g_LocalEvents.dispatchEvent(new GameEvent("MISSION_CHANGE"));
      }
      
      public static function onCommitMission(param1:ByteArray) : void
      {
      }
      
      public static function onReceiveOpenFunction(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         var _loc3_:Array = [];
         _loc7_ = 0;
         while(_loc7_ <= 6)
         {
            _loc3_[_loc7_] = true;
            _loc7_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc2_)
         {
            _loc6_ = param1.readInt();
            _loc5_ = param1.readShort();
            if(_loc4_ == 1)
            {
               _loc3_[_loc6_] = true;
            }
            else if(_loc5_ == 1)
            {
               _loc3_[_loc6_] = true;
            }
            else
            {
               _loc3_[_loc6_] = false;
            }
            _loc7_++;
         }
         MissionModule.getInstance().getFunctionArr(_loc3_);
      }
      
      private static function onGradualOpen(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc2_-- > 0)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
      }
      
      private static function receiveLineFinish(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         DataMissionControl.getInstance().receiveLineComplete(_loc2_);
      }
      
      private static function receiveLineFinishList(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_.push(ByteArrayUtilsForRead.readInt(param1));
            _loc3_++;
         }
         DataMissionControl.getInstance().receiveCompletedLine(_loc4_);
      }
   }
}

