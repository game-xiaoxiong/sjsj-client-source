package func.roomInvite
{
   import cfg.Global;
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import event.FriendListEvent;
   import net.protocol.room.Send;
   import utils.DateManage;
   
   public class RoomInviteControl
   {
      
      private static const DELAY_TIME:int = 300;
      
      private static var g_instance:RoomInviteControl;
      
      private var m_playerVec:Vector.<RoomInviteOnePlayer>;
      
      private var m_selectedPlayer:Vector.<RoomInviteOnePlayer>;
      
      private var m_selectedFriendVec:Vector.<RoomInviteOnePlayer>;
      
      private var m_panel:RoomInvitePanel;
      
      private var m_requestTime:int;
      
      private var m_inviteType:int;
      
      private var m_startPlayerIndex:int;
      
      private var m_hasChangeFriendList:Boolean;
      
      public function RoomInviteControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("RoomInviteDataControl 是单例");
         }
         Global.g_LocalEvents.addEventListener("friend_list_add",onFriendListAdd);
      }
      
      public static function getInstance() : RoomInviteControl
      {
         if(!g_instance)
         {
            g_instance = new RoomInviteControl();
         }
         return g_instance;
      }
      
      public function get inviteType() : int
      {
         return m_inviteType;
      }
      
      public function set inviteType(param1:int) : void
      {
         m_inviteType = param1;
      }
      
      private function onFriendListAdd(param1:FriendListEvent) : void
      {
         this.m_hasChangeFriendList = true;
         this.refresh();
      }
      
      public function switchTab() : void
      {
         if(this.m_hasChangeFriendList)
         {
            this.checkList();
         }
         this.refresh();
      }
      
      public function receivePlayerVec(param1:Vector.<RoomInviteOnePlayer>) : void
      {
         this.m_playerVec = param1;
         for each(var _loc2_:RoomInviteOnePlayer in m_playerVec)
         {
            _loc2_.hasInvited = false;
         }
         this.checkList();
         this.refresh();
      }
      
      public function requestPlayerList(param1:Boolean = false) : void
      {
         if(param1)
         {
            trace("向服务器申请玩家列表");
            m_requestTime = DateManage.getInstance().getTime().time / 1000 + 300;
            Send.requestInvitePlayer();
            return;
         }
         if(!this.m_playerVec || m_requestTime < DateManage.getInstance().getTime().time / 1000 || m_requestTime - 300 > DateManage.getInstance().getTime().time / 1000)
         {
            trace("向服务器申请玩家列表");
            m_requestTime = DateManage.getInstance().getTime().time / 1000 + 300;
            Send.requestInvitePlayer();
         }
         else
         {
            this.receivePlayerVec(this.m_playerVec);
         }
      }
      
      public function get isOpen() : Boolean
      {
         return this.m_panel && this.m_panel.isPopUp;
      }
      
      private function checkList() : void
      {
         var _loc2_:RoomInviteOnePlayer = null;
         var _loc1_:int = 0;
         var _loc4_:AdventureData = null;
         m_selectedFriendVec = new Vector.<RoomInviteOnePlayer>();
         m_selectedPlayer = new Vector.<RoomInviteOnePlayer>();
         var _loc3_:int = 0;
         var _loc5_:int = 100;
         if(RoomControl.getInstance().isInRoom)
         {
            _loc1_ = RoomControl.getInstance().stateData.roomType;
            _loc4_ = AdventureModel.getInstance().getDataById(_loc1_);
            if(_loc4_)
            {
               _loc3_ = int(_loc4_.minLevel);
               _loc5_ = int(_loc4_.maxLevel);
            }
         }
         for each(_loc2_ in m_playerVec)
         {
            if(GameData.g_friendList.getValue(_loc2_.playerName))
            {
               m_selectedFriendVec.push(_loc2_);
            }
            else if(_loc2_.soulLevel >= _loc3_ && _loc2_.soulLevel <= _loc5_)
            {
               m_selectedPlayer.push(_loc2_);
            }
         }
         m_startPlayerIndex = Math.random() * m_selectedPlayer.length;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new RoomInvitePanel();
         }
         m_panel.show();
         var _loc1_:Boolean = true;
         this.requestPlayerList(_loc1_);
      }
      
      public function closePanel() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
      
      private function refresh() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.refresh();
         }
      }
      
      public function get selectedPlayerVec() : Vector.<RoomInviteOnePlayer>
      {
         return this.m_selectedPlayer;
      }
      
      public function get selectedFriendVec() : Vector.<RoomInviteOnePlayer>
      {
         return this.m_selectedFriendVec;
      }
      
      public function get startIndex() : int
      {
         return this.m_startPlayerIndex;
      }
   }
}

