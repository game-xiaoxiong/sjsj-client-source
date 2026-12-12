package net.protocol.pata
{
   import control.pass.PassControl;
   import data.GameData;
   import data.PlayerData;
   import data.pata.PA_TA_STATE;
   import data.pata.PaTaData;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.pata.PaTaControl;
   import ui.sceneMovie.SceneMovieControl;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5412,receiveInitData);
         Gateway.register(5413,receiveUpdata);
         Gateway.register(5414,rsvPassTower);
         Gateway.register(5416,rsvLeaveDragon);
         Gateway.register(4615,rsvHeroBoard);
      }
      
      public static function receiveInitData(param1:ByteArray) : void
      {
         var _loc2_:PA_TA_STATE = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = param1.readByte();
         var _loc6_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc2_ = new PA_TA_STATE();
            _loc2_.passId = param1.readInt();
            _loc2_.maxLevel = param1.readInt();
            _loc2_.maxLevelTime = param1.readUnsignedInt();
            _loc3_ = int(param1.readUnsignedInt());
            _loc4_ = int(param1.readUnsignedInt());
            PaTaData.dataList[0] = _loc2_;
            _loc6_++;
         }
         Send.getBoard();
      }
      
      public static function receiveUpdata(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc5_:PA_TA_STATE = null;
         var _loc2_:PA_TA_STATE = new PA_TA_STATE();
         _loc2_.passId = param1.readInt();
         _loc2_.maxLevel = param1.readInt();
         _loc2_.maxLevelTime = param1.readUnsignedInt();
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc4_:int = int(param1.readUnsignedInt());
         _loc6_ = 0;
         while(_loc6_ < PaTaData.dataList.length)
         {
            _loc5_ = PaTaData.dataList[_loc6_] as PA_TA_STATE;
            PaTaData.totalTime = _loc2_.maxLevelTime;
            PaTaData.curFloor = _loc2_.maxLevel;
            PaTaControl.getInstance().resetCurFloor();
            if(_loc2_.maxLevel < PaTaData.dataList[_loc6_].maxLevel)
            {
               _loc2_.maxLevel = PaTaData.dataList[_loc6_].maxLevel;
               _loc2_.maxLevelTime = PaTaData.dataList[_loc6_].maxLevelTime;
            }
            else if(_loc2_.maxLevel == PaTaData.dataList[_loc6_].maxLevel)
            {
               if(_loc2_.maxLevelTime > PaTaData.dataList[_loc6_].maxLevelTime)
               {
                  _loc2_.maxLevelTime = PaTaData.dataList[_loc6_].maxLevelTime;
               }
            }
            if(_loc5_.passId == _loc2_.passId)
            {
               PaTaData.dataList[_loc6_] = _loc2_;
               break;
            }
            _loc6_++;
         }
      }
      
      public static function rsvPassTower(param1:ByteArray) : void
      {
         PaTaData.rewardItemID = param1.readInt();
         PaTaData.rewardItemCount = param1.readInt();
         SceneMovieControl.getInstance().addSceneMovie("SJ_Pass_Success");
         PaTaData.curFloor = 40;
         PaTaControl.getInstance().showRewardView();
         PaTaData.passAll = true;
         PassControl.getInstance().isSuccess = true;
      }
      
      public static function rsvLeaveDragon(param1:ByteArray) : void
      {
         PaTaData.rewardItemID = param1.readInt();
         PaTaData.rewardItemCount = param1.readInt();
      }
      
      public static function rsvHeroBoard(param1:ByteArray) : void
      {
         var _loc5_:Object = null;
         var _loc6_:int = int(param1.readUnsignedInt());
         var _loc8_:int = 0;
         var _loc7_:int = 40;
         PaTaData.heroList = new Array(_loc7_);
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            PaTaData.heroList[_loc8_] = {
               "floor":_loc7_ - _loc8_,
               "time":100
            };
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc6_)
         {
            _loc5_ = {};
            _loc5_.id = param1.readUnsignedInt();
            _loc5_.name = param1.readUTF();
            _loc5_.sex = param1.readUnsignedInt();
            _loc5_.floor = param1.readUnsignedInt();
            _loc5_.time = param1.readUnsignedInt();
            _loc5_.soulName = param1.readUTF();
            _loc5_.vip = param1.readUnsignedInt();
            PaTaData.heroList[_loc7_ - _loc5_.floor] = _loc5_;
            _loc8_++;
         }
         var _loc4_:PlayerData = GameData.me;
         var _loc3_:Array = PaTaData.heroList;
         var _loc2_:PA_TA_STATE = PaTaData.dataList[0];
         if(_loc2_ == null)
         {
            _loc2_ = new PA_TA_STATE();
         }
         _loc2_.powerfulLevel = 0;
         _loc2_.powerfulLevelTime = 0;
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            if(_loc3_[_loc8_]["id"] == _loc4_.id)
            {
               _loc2_.powerfulLevel = PaTaData.heroList[_loc8_].floor;
               _loc2_.powerfulLevelTime = PaTaData.heroList[_loc8_].time;
               break;
            }
            _loc8_++;
         }
         PaTaControl.getInstance().resetHeroData();
      }
   }
}

