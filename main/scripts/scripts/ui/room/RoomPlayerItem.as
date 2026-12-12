package ui.room
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import control.ui.ChatControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.PlayerData;
   import data.SoulAvatarData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.roomInvite.RoomInviteControl;
   import net.protocol.chat.Send;
   import render.role.PlayerFashionWithTalk;
   import ui.options.OptionsControl;
   import ui.prompt.PromptControl;
   import ui.social.relation.TeamMemberRelationGrid;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   
   public class RoomPlayerItem
   {
      
      private var m_mcPlayer:MovieClip;
      
      private var m_btn:SimpleButton;
      
      private var m_mcCountDown:MovieClip;
      
      private var m_mcOwner:MovieClip;
      
      private var m_mcReady:MovieClip;
      
      private var m_mcClosed:MovieClip;
      
      private var m_mcAvailable:MovieClip;
      
      private var m_mcPlaceHolder:MovieClip;
      
      private var m_mcBgNor:MovieClip;
      
      private var m_mcBgOver:MovieClip;
      
      private var m_mcBgCloseOver:MovieClip;
      
      private var m_mcBgCloseNor:MovieClip;
      
      private var m_btnOpen:SimpleButton;
      
      private var m_btnClose:SimpleButton;
      
      private var m_txtName:F_playerName;
      
      private var m_mcPlayerSoul:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_textLevel:F_label;
      
      private var m_mcGridBackGround:MovieClip;
      
      private var m_playerData:PlayerData;
      
      private var m_isShowOpenClose:Boolean = false;
      
      private var m_isOver:Boolean = false;
      
      private var m_playerImage:PlayerFashionWithTalk;
      
      private var m_id:int;
      
      private var m_state:int;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_mcSoulBackground:MovieClip;
      
      private var m_cardMask:MovieClip;
      
      private var m_btnInviteFriend:SimpleButton;
      
      private var m_mcVeteranReturn:MovieClip;
      
      private var m_mcIsNew:MovieClip;
      
      private var m_mcCredit:MovieClip;
      
      private var m_txtCredit:F_label;
      
      private var m_relationVec:Vector.<TeamMemberRelationGrid>;
      
      private var m_mcInvite:MovieClip;
      
      private var m_mcOptions:MovieClip;
      
      private var m_btnCamp:SimpleButton;
      
      private var m_btnPrivate:SimpleButton;
      
      private var m_btnTeam:SimpleButton;
      
      private var m_btnWorld:SimpleButton;
      
      private var m_btnNation:SimpleButton;
      
      private var m_btnFriend:SimpleButton;
      
      public function RoomPlayerItem(param1:MovieClip, param2:int)
      {
         var _loc4_:TeamMemberRelationGrid = null;
         var _loc3_:int = 0;
         super();
         if(!param1)
         {
            throw new Error("房间中给的player是空的");
         }
         this.m_id = param2;
         this.m_mcPlayer = param1;
         this.m_btn = param1["fla_btn"];
         this.m_btn.addEventListener("mouseOver",onMouseOver);
         this.m_btn.addEventListener("mouseOut",onMouseOut);
         this.m_btn.addEventListener("click",onMouseClick);
         this.m_mcCountDown = param1["fla_mcCountDown"];
         this.m_mcCountDown.mouseEnabled = false;
         this.m_mcCountDown.visible = false;
         this.m_mcOwner = param1["fla_mcOwner"];
         this.m_mcOwner.mouseEnabled = false;
         this.m_mcOwner.visible = false;
         this.m_mcReady = param1["fla_mcReady"];
         this.m_mcReady.mouseEnabled = false;
         this.m_mcReady.visible = false;
         this.m_mcClosed = param1["fla_mcClosed"];
         this.m_mcClosed.mouseEnabled = false;
         this.m_mcClosed.visible = false;
         this.m_mcAvailable = param1["fla_mcAvailable"];
         this.m_mcAvailable.mouseEnabled = false;
         this.m_mcAvailable.visible = false;
         this.m_mcCredit = param1["fla_mcCredit"];
         if(this.m_mcCredit)
         {
            this.m_mcCredit.mouseEnabled = false;
            this.m_mcCredit.visible = false;
            m_txtCredit = new F_label(m_mcCredit["fla_txtCredit"] as TextField);
         }
         m_mcInvite = param1["fla_mcInvitePlayer"];
         if(m_mcInvite)
         {
            m_mcInvite.visible = false;
            m_btnInviteFriend = m_mcInvite["fla_btnInvitePlayer"];
            m_btnInviteFriend.addEventListener("mouseOver",onShowInvite);
            this.m_mcOptions = m_mcInvite["fla_mcOptions"];
            this.m_mcOptions.visible = false;
            m_btnNation = m_mcOptions["fla_btnNation"];
            m_btnCamp = m_mcOptions["fla_btnCamp"];
            m_btnPrivate = m_mcOptions["fla_btnPrivate"];
            m_btnTeam = m_mcOptions["fla_btnTeam"];
            m_btnFriend = m_mcOptions["fla_btnFriend"];
            m_btnWorld = m_mcOptions["fla_btnWorld"];
            m_btnNation.addEventListener("click",onClickNation);
            m_btnCamp.addEventListener("click",onClickCamp);
            m_btnPrivate.addEventListener("click",onClickInviteFriend);
            m_btnTeam.addEventListener("click",onClickTeam);
            m_btnFriend.addEventListener("click",onClickFriend);
            m_btnWorld.addEventListener("click",onClickWorld);
         }
         else
         {
            m_btnInviteFriend = param1["fla_btnInvitePlayer"];
            if(m_btnInviteFriend)
            {
               m_btnInviteFriend.visible = false;
               m_btnInviteFriend.addEventListener("click",onClickInviteFriend);
            }
         }
         this.m_mcPlaceHolder = param1["fla_mcPlaceHolder"];
         this.m_mcPlaceHolder.mouseEnabled = false;
         this.m_mcBgNor = param1["fla_mcBgNor"];
         this.m_mcBgNor.mouseEnabled = false;
         this.m_mcBgOver = param1["fla_mcBgOver"];
         this.m_mcBgOver.mouseEnabled = false;
         this.m_mcBgOver.visible = false;
         this.m_mcBgCloseOver = param1["fla_mcBgCloseOver"];
         this.m_mcBgCloseOver.mouseEnabled = false;
         this.m_mcBgCloseOver.visible = false;
         this.m_mcBgCloseNor = param1["fla_mcBgCloseNor"];
         this.m_mcBgCloseNor.mouseEnabled = false;
         this.m_mcBgCloseNor.visible = false;
         this.m_btnOpen = param1["fla_btnOpen"];
         this.m_btnOpen.addEventListener("click",onOpenClick);
         this.m_btnOpen.visible = false;
         this.m_btnClose = param1["fla_btnClose"];
         this.m_btnClose.addEventListener("click",onCloseClick);
         this.m_btnClose.visible = false;
         this.m_txtName = new F_playerName(param1["fla_txtName"]);
         this.m_txtName.text = "";
         this.m_cardMask = param1["fla_mcCardMask"] as MovieClip;
         this.m_mcPlayerSoul = param1["fla_mcPlayerSoul"] as MovieClip;
         m_mcGridBackGround = m_mcPlayerSoul["fla_mcGridBackGround"] as MovieClip;
         m_mcAvatarHolder = m_mcPlayerSoul["fla_mcAvatarHolder"] as MovieClip;
         m_textLevel = new F_label(m_mcPlayerSoul["fla_textLevel"] as TextField);
         m_mcSoulBackground = param1["fla_mcSoulBackground"] as MovieClip;
         m_soulAvatar = new ResetBitmap();
         this.m_mcAvatarHolder.addChild(this.m_soulAvatar);
         m_mcVeteranReturn = param1["fla_mcVeteranReturn"];
         m_mcIsNew = param1["fla_mcIsNew"];
         m_relationVec = new Vector.<TeamMemberRelationGrid>();
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            if(param1["fla_mcRelation" + _loc3_])
            {
               _loc4_ = new TeamMemberRelationGrid(_loc3_,param1["fla_mcRelation" + _loc3_]);
               _loc4_.visible = false;
               m_relationVec.push(_loc4_);
            }
            _loc3_++;
         }
      }
      
      public function refreshRelationMark(param1:Array) : void
      {
         var _loc4_:Object = null;
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         clearMemberRelationMark();
         if(this.hasPlayer)
         {
            if(this.m_playerData)
            {
               _loc3_ = 0;
               while(_loc3_ < param1.length)
               {
                  _loc4_ = param1[_loc3_];
                  if(_loc4_ && _loc4_.id == this.m_playerData.id)
                  {
                     _loc2_ = _loc4_.list;
                     if(_loc2_ && _loc2_.length > 0)
                     {
                        _loc5_ = 0;
                        while(_loc5_ < _loc2_.length)
                        {
                           if(_loc5_ < m_relationVec.length)
                           {
                              if(m_relationVec[_loc5_])
                              {
                                 m_relationVec[_loc5_].visible = true;
                                 m_relationVec[_loc5_].update(_loc2_[_loc5_]);
                              }
                           }
                           _loc5_++;
                        }
                     }
                     break;
                  }
                  _loc3_++;
               }
            }
         }
      }
      
      public function clearMemberRelationMark() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_relationVec.length)
         {
            m_relationVec[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      public function get mcPlayer() : MovieClip
      {
         return m_mcPlayer;
      }
      
      private function onShowInvite(param1:MouseEvent) : void
      {
         this.m_mcOptions.visible = true;
         this.m_btn.addEventListener("mouseOver",onHideInvite);
      }
      
      private function onHideInvite(param1:MouseEvent) : void
      {
         this.m_mcOptions.visible = false;
      }
      
      private function onClickInviteFriend(param1:MouseEvent) : void
      {
         if(m_id == 3 && RoomControl.getInstance().checkCurrentType() == 10)
         {
            RoomInviteControl.getInstance().inviteType = 1;
         }
         else
         {
            RoomInviteControl.getInstance().inviteType = 0;
         }
         RoomInviteControl.getInstance().openPanel();
      }
      
      private function onClickFriend(param1:MouseEvent) : void
      {
         sendInvite(14);
      }
      
      private function onClickWorld(param1:MouseEvent) : void
      {
         sendInvite(0);
      }
      
      private function onClickTeam(param1:MouseEvent) : void
      {
         sendInvite(1);
      }
      
      private function onClickNation(param1:MouseEvent) : void
      {
         sendInvite(13);
      }
      
      private function onClickCamp(param1:MouseEvent) : void
      {
         sendInvite(12);
      }
      
      private function sendInvite(param1:int) : void
      {
         if(ChatControl.getInstance().checkInviteCDTime())
         {
            Send.requestInviteToRoom(0,0,1,param1);
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.m_mcBgNor.visible = false;
         this.m_mcBgOver.visible = false;
         this.m_mcBgCloseNor.visible = false;
         this.m_mcBgCloseOver.visible = false;
         this.m_isOver = true;
         if(this.isOpen)
         {
            this.m_mcBgOver.visible = true;
         }
         else
         {
            this.m_mcBgCloseOver.visible = true;
         }
      }
      
      private function get isOpen() : Boolean
      {
         return RoomControl.getInstance().stateData.getRoomSeatState(this.m_id).isOpen;
      }
      
      private function get isLock() : Boolean
      {
         return RoomControl.getInstance().stateData.getRoomSeatState(this.m_id).isLock;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_mcBgNor.visible = false;
         this.m_mcBgOver.visible = false;
         this.m_mcBgCloseNor.visible = false;
         this.m_mcBgCloseOver.visible = false;
         this.m_isOver = false;
         if(this.isOpen)
         {
            this.m_mcBgNor.visible = true;
         }
         else
         {
            this.m_mcBgCloseNor.visible = true;
         }
      }
      
      private function onOpenClick(param1:MouseEvent) : void
      {
         if(!this.m_playerData)
         {
            if(!this.isLock)
            {
               RoomControl.getInstance().requestChangeSite(this.m_id,0);
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("该模式下不能打开这个位置。");
            }
         }
      }
      
      private function onCloseClick(param1:MouseEvent) : void
      {
         if(!this.m_playerData)
         {
            RoomControl.getInstance().requestChangeSite(this.m_id,1);
         }
         else if(this.m_playerData.id != GameData.g_id)
         {
            RoomControl.getInstance().requestKickPlayer(this.m_playerData.id);
         }
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         if(!this.m_playerData)
         {
            if(!this.isOpen)
            {
               if(!this.isLock)
               {
                  RoomControl.getInstance().requestChangeSite(this.m_id,0);
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("该模式下不能打开这个位置。");
               }
            }
            else
            {
               RoomControl.getInstance().onClickPlayer(this.m_id);
            }
         }
         else if(this.m_playerData.id != GameData.g_id)
         {
            OptionsControl.getInstance().showList(4,this.m_playerData);
         }
      }
      
      public function resetOpenState() : void
      {
         this.m_mcBgNor.visible = false;
         this.m_mcBgOver.visible = false;
         this.m_mcBgCloseNor.visible = false;
         this.m_mcBgCloseOver.visible = false;
         this.m_mcClosed.visible = false;
         this.m_mcAvailable.visible = false;
         if(m_mcInvite)
         {
            m_mcInvite.visible = false;
         }
         else if(m_btnInviteFriend)
         {
            m_btnInviteFriend.visible = false;
         }
         if(isOpen)
         {
            if(this.m_isOver)
            {
               this.m_mcBgOver.visible = true;
            }
            else
            {
               this.m_mcBgNor.visible = true;
            }
            if(!this.m_playerData)
            {
               if(m_mcInvite)
               {
                  if(RoomControl.getInstance().stateData.isAudience == false && RoomControl.getInstance().stateData.panelPosition == 0)
                  {
                     m_mcInvite.visible = true;
                  }
               }
               else
               {
                  this.m_mcAvailable.visible = true;
                  if(m_btnInviteFriend && RoomControl.getInstance().stateData.isAudience == false && RoomControl.getInstance().stateData.panelPosition == 0)
                  {
                     this.m_btnInviteFriend.visible = true;
                  }
               }
            }
         }
         else
         {
            if(this.m_isOver)
            {
               this.m_mcBgCloseNor.visible = true;
            }
            else
            {
               this.m_mcBgCloseOver.visible = true;
            }
            this.m_mcClosed.visible = true;
            m_mcSoulBackground.visible = false;
         }
         this.resetOpenCloseButton();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mcPlayer.visible = param1;
      }
      
      public function get hasPlayer() : Boolean
      {
         if(this.m_playerData)
         {
            return true;
         }
         return false;
      }
      
      public function get playerId() : int
      {
         if(this.m_playerData)
         {
            return this.m_playerData.id;
         }
         return 0;
      }
      
      private function reset() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SoulAvatarData = null;
         if(this.m_mcCredit)
         {
            this.m_mcCredit.visible = false;
         }
         if(this.m_playerData)
         {
            if(!this.m_playerImage)
            {
               this.m_playerImage = new PlayerFashionWithTalk();
               m_playerImage.setNationIconPosition(-4,-10);
               this.m_mcPlaceHolder.addChild(this.m_playerImage);
               this.m_playerImage.setMask(this.m_cardMask);
            }
            this.m_playerImage.visible = true;
            this.m_playerImage.reset(this.m_playerData);
            _loc1_ = int(m_playerData.avatarResId);
            _loc2_ = DataSoulAvatarControl.getInstance().getSoulAvata(_loc1_);
            if(_loc2_)
            {
               this.m_mcPlayerSoul.visible = true;
               m_soulAvatar.getBitmapDataByStr(_loc2_.avatarName,15);
               this.m_textLevel.text = "Lv." + this.m_playerData.level;
            }
            else
            {
               this.m_mcPlayerSoul.visible = false;
            }
            this.m_mcAvailable.visible = false;
            if(m_mcInvite)
            {
               m_mcInvite.visible = false;
            }
            else if(this.m_btnInviteFriend)
            {
               this.m_btnInviteFriend.visible = false;
            }
            this.m_txtName.update(this.m_playerData);
            this.m_txtName.showFrame = true;
            trace("this.m_txtName.text:",this.m_txtName.text);
            if(m_mcVeteranReturn)
            {
               if(m_playerData.isReturn == 1)
               {
                  m_mcVeteranReturn.visible = true;
               }
               else
               {
                  m_mcVeteranReturn.visible = false;
               }
            }
            if(this.m_mcIsNew)
            {
               if(m_mcVeteranReturn && m_mcVeteranReturn.visible)
               {
                  this.m_mcIsNew.y = 137;
               }
               else
               {
                  this.m_mcIsNew.y = 116;
               }
               this.m_mcIsNew.visible = m_playerData.isNew == 1;
            }
            m_mcSoulBackground.visible = true;
            if(this.m_mcCredit)
            {
               this.m_mcCredit.visible = true;
               this.m_txtCredit.text = "信誉分:" + this.m_playerData.credit;
            }
         }
         else
         {
            if(this.m_playerImage)
            {
               this.m_playerImage.visible = false;
               m_playerImage.destroy();
            }
            this.m_mcPlayerSoul.visible = false;
            this.m_txtName.text = "";
            this.m_txtName.showFrame = false;
            if(this.isOpen)
            {
               if(m_mcInvite)
               {
                  if(RoomControl.getInstance().stateData.isAudience == false)
                  {
                     m_mcInvite.visible = true;
                  }
               }
               else
               {
                  this.m_mcAvailable.visible = true;
                  if(m_btnInviteFriend && RoomControl.getInstance().stateData.isAudience == false)
                  {
                     m_btnInviteFriend.visible = true;
                  }
               }
            }
            m_mcSoulBackground.visible = false;
            if(m_mcVeteranReturn)
            {
               m_mcVeteranReturn.visible = false;
            }
            if(this.m_mcIsNew)
            {
               this.m_mcIsNew.visible = false;
            }
         }
         this.resetOpenCloseButton();
      }
      
      private function resetState() : void
      {
         m_mcOwner.visible = false;
         m_mcReady.visible = false;
         switch(this.m_state)
         {
            case 0:
               break;
            case 1:
               m_mcReady.visible = true;
               break;
            case 2:
               m_mcOwner.visible = true;
         }
      }
      
      private function resetOpenCloseButton() : void
      {
         this.m_btnClose.visible = false;
         this.m_btnOpen.visible = false;
         var _loc1_:Boolean = RoomControl.getInstance().isRoomOwner;
         if(_loc1_)
         {
            if(isOpen)
            {
               if(this.m_playerData && this.m_playerData.id == GameData.g_id)
               {
                  this.m_btnClose.visible = false;
               }
               else
               {
                  this.m_btnClose.visible = true;
               }
            }
            else if(this.isLock)
            {
               this.m_btnOpen.visible = false;
            }
            else
            {
               this.m_btnOpen.visible = true;
            }
         }
      }
      
      public function getPlayerItemData() : RoomPlayerItemData
      {
         return RoomControl.getInstance().stateData.getRoomPlayerByIndex(this.m_id);
      }
      
      public function refresh() : void
      {
         var _loc1_:RoomPlayerItemData = RoomControl.getInstance().stateData.getRoomPlayerByIndex(this.m_id);
         if(_loc1_)
         {
            this.m_playerData = _loc1_.playerData;
            this.m_state = _loc1_.state;
         }
         else
         {
            this.m_playerData = null;
            this.m_state = 0;
         }
         this.reset();
         this.resetState();
         this.resetOpenState();
      }
      
      public function addPlayerChat(param1:int, param2:DataChatMsg) : void
      {
         if(this.m_playerData && this.m_playerData.id == param1)
         {
            if(this.m_playerImage)
            {
               this.m_playerImage.addTalk(param2);
            }
         }
      }
   }
}

