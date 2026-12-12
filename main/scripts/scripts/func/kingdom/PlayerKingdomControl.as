package func.kingdom
{
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.friendData.FriendRoleData;
   import flash.utils.ByteArray;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.other.OtherKingdomData;
   import func.kingdom.other.OtherKingdomModule;
   import utils.HashMap;
   
   public class PlayerKingdomControl
   {
      
      private static var g_instance:PlayerKingdomControl;
      
      private var m_kingdomHash:HashMap;
      
      private var m_friendDataArr:Array;
      
      public var m_stateData1:Array = [];
      
      public var m_stateData2:Array = [];
      
      public var m_stateData3:Array = [];
      
      public var m_stateData4:Array = [];
      
      public var m_stateData5:Array = [];
      
      public var state1:int = 2;
      
      public var state2:int = 2;
      
      public var state3:int = 2;
      
      public var state4:int = 2;
      
      public var state5:int = 2;
      
      public function PlayerKingdomControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("PlayerKingdomControl是单例");
         }
         init();
      }
      
      public static function getInstance() : PlayerKingdomControl
      {
         if(!g_instance)
         {
            g_instance = new PlayerKingdomControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_kingdomHash = new HashMap();
         m_friendDataArr = [];
      }
      
      public function getDataById(param1:int) : OtherKingdomData
      {
         return this.m_kingdomHash.getValue(param1);
      }
      
      public function setFriendData(param1:IroleData) : void
      {
         m_friendDataArr[param1.id] = param1;
      }
      
      public function getOrCreateData(param1:int) : OtherKingdomData
      {
         var _loc3_:PlayerData = null;
         var _loc2_:IroleData = null;
         var _loc5_:FriendRoleData = null;
         if(param1 == 0)
         {
            param1 = int(GameData.g_id);
         }
         var _loc4_:OtherKingdomData = m_kingdomHash.getValue(param1);
         if(!_loc4_)
         {
            _loc3_ = GameData.g_playerList.getPlayer(param1);
            if(!_loc3_)
            {
               if(this.m_friendDataArr[param1])
               {
                  _loc2_ = this.m_friendDataArr[param1];
                  if(_loc2_ is PlayerData)
                  {
                     _loc3_ = _loc2_ as PlayerData;
                     if(_loc3_ && _loc3_.vipLevel == 0)
                     {
                        _loc5_ = GameData.g_friendList.getValue(_loc3_.name);
                        if(_loc5_ && _loc5_.VIPLevel > 0)
                        {
                           _loc3_.vipLevel = _loc5_.VIPLevel;
                           _loc3_.vipStatus = _loc5_.VIPState;
                        }
                     }
                  }
                  else
                  {
                     _loc3_ = new PlayerData();
                     _loc3_.id = param1;
                     _loc3_.name = "未知";
                     _loc3_.name = _loc2_.name;
                  }
               }
            }
            _loc4_ = new OtherKingdomData(_loc3_);
            m_kingdomHash.put(param1,_loc4_);
         }
         return _loc4_;
      }
      
      public function getMyData() : OtherKingdomData
      {
         return this.getOrCreateData(GameData.g_id);
      }
      
      public function getMyBuildingData(param1:int) : AbsBuildingData
      {
         var _loc2_:OtherKingdomData = this.getMyData();
         return _loc2_.getBuildingData(param1);
      }
      
      public function receiveKingdomData(param1:int, param2:ByteArray) : void
      {
         var _loc3_:OtherKingdomData = this.getOrCreateData(param1);
         _loc3_.receiveResData(param2);
         _loc3_.receiveBuildingData(param2,param1);
         _loc3_.receiveBackGroundData(param2);
         if(param1 == GameData.g_id || param1 == 0)
         {
            KingdomModule.getInstance().update();
         }
         else
         {
            OtherKingdomModule.getInstance().update(param1);
         }
      }
      
      public function receiveKingdomStatus(param1:int, param2:int) : void
      {
         var _loc3_:OtherKingdomData = this.getOrCreateData(param1);
         _loc3_.kingdomStatus = param2;
      }
      
      public function receiveResData(param1:int, param2:ByteArray) : void
      {
         var _loc3_:OtherKingdomData = this.getOrCreateData(param1);
         _loc3_.receiveResData(param2);
         if(param1 == GameData.g_id || param1 == 0)
         {
            KingdomModule.getInstance().update();
            KingdomModule.getInstance().updateFriendPanel();
         }
         else
         {
            OtherKingdomModule.getInstance().update(param1);
         }
      }
      
      public function receiveBuildingData(param1:int, param2:ByteArray) : void
      {
         var _loc3_:OtherKingdomData = this.getOrCreateData(param1);
         _loc3_.receiveBuildingData(param2,param1);
         if(param1 == GameData.g_id || param1 == 0)
         {
            KingdomModule.getInstance().update();
         }
         else
         {
            OtherKingdomModule.getInstance().update(param1);
         }
      }
      
      public function receiveBackGroundData(param1:int, param2:ByteArray) : void
      {
         var _loc3_:OtherKingdomData = this.getOrCreateData(param1);
         _loc3_.receiveBackGroundData(param2);
         if(param1 == GameData.g_id || param1 == 0)
         {
            KingdomModule.getInstance().update();
         }
         else
         {
            OtherKingdomModule.getInstance().update(param1);
         }
      }
   }
}

