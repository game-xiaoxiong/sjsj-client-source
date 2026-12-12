package func.roomInvite
{
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import data.GameData;
   import data.PlayerData;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.chat.Send;
   import ui.options.OptionsControl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class OneRoomPlayerItem
   {
      
      private var m_content:MovieClip;
      
      private var m_textPlayerName:F_label;
      
      private var m_textSoulName:F_label;
      
      private var m_mcGPIcon:MovieClip;
      
      private var m_btnInvite:F_button;
      
      private var m_btnAddFriend:F_button;
      
      private var m_mcSex:MovieClip;
      
      private var m_btnBackGround:F_button;
      
      private var m_GPIcon:ResetBitmap;
      
      private var m_playerData:RoomInviteOnePlayer;
      
      private var m_sex:int;
      
      public function OneRoomPlayerItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_textPlayerName = new F_label(m_content["fla_textPlayerName"] as TextField);
         m_textSoulName = new F_label(m_content["fla_textSoulName"] as TextField);
         m_mcGPIcon = m_content["fla_mcGPIcon"] as MovieClip;
         m_mcGPIcon.mouseEnabled = false;
         m_mcGPIcon.mouseChildren = false;
         m_btnInvite = new F_button(m_content["fla_btnInvite"] as SimpleButton);
         m_btnAddFriend = new F_button(m_content["fla_btnAddFriend"] as SimpleButton);
         m_mcSex = m_content["fla_mcSex"] as MovieClip;
         m_sex = 1;
         m_mcSex.gotoAndStop(m_sex);
         m_mcSex.mouseEnabled = false;
         m_mcSex.mouseChildren = false;
         m_GPIcon = new ResetBitmap();
         this.m_mcGPIcon.addChild(m_GPIcon);
         m_btnBackGround = new F_button(m_content["fla_btnBackGround"] as SimpleButton);
         m_btnInvite.addEventListener("click",onInviteFriend);
         m_btnAddFriend.addEventListener("click",onAddFriend);
         m_btnBackGround.addEventListener("click",onShowOption);
      }
      
      private function onShowOption(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(this.m_playerData)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_playerData.playerId;
            _loc2_.name = m_playerData.playerName;
            OptionsControl.getInstance().showList(4,_loc2_);
         }
      }
      
      public function resetPlayerData(param1:RoomInviteOnePlayer, param2:int = 1) : void
      {
         var _loc4_:PlayerData = null;
         var _loc3_:String = null;
         m_playerData = param1;
         if(!m_playerData)
         {
            this.m_content.visible = false;
         }
         else
         {
            this.m_content.visible = true;
            _loc4_ = new PlayerData();
            _loc4_.name = m_playerData.playerName;
            _loc4_.id = m_playerData.playerId;
            _loc4_.vipStatus = m_playerData.vipStatus;
            _loc4_.vipLevel = m_playerData.vipLevel;
            m_textPlayerName.text = _loc4_.name;
            _loc3_ = SoulModel.getInstance().getSoulNameByID(m_playerData.soulId);
            m_textSoulName.text = _loc3_ + "  Lv." + m_playerData.soulLevel;
            if(_loc4_.IAmGP)
            {
               m_GPIcon.visible = true;
               m_GPIcon.getBitmapDataByStr("Fla_Icon_GP" + m_playerData.vipLevel + "_Png");
            }
            else
            {
               m_GPIcon.visible = false;
            }
            if(m_playerData.sex == 0 && m_sex != 2)
            {
               m_sex = 2;
               m_mcSex.gotoAndStop(m_sex);
            }
            else if(m_playerData.sex == 1 && m_sex != 1)
            {
               m_sex = 1;
               m_mcSex.gotoAndStop(m_sex);
            }
            if(param2 == 1)
            {
               this.m_btnAddFriend.visible = false;
               this.m_btnInvite.visible = true;
               if(this.m_playerData.hasInvited)
               {
                  this.m_btnInvite.enabled = false;
               }
               else
               {
                  this.m_btnInvite.enabled = true;
               }
            }
            else
            {
               this.m_btnAddFriend.visible = true;
               this.m_btnInvite.visible = false;
               if(GameData.g_friendList.getValue(this.m_playerData.playerName))
               {
                  this.m_btnAddFriend.enabled = false;
               }
               else
               {
                  this.m_btnAddFriend.enabled = true;
               }
            }
         }
      }
      
      private function onInviteFriend(param1:MouseEvent) : void
      {
         if(!RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("你不在房间中，无法邀请好友");
            return;
         }
         if(m_playerData)
         {
            Send.requestInviteToRoom(m_playerData.playerId,RoomInviteControl.getInstance().inviteType);
            this.m_playerData.hasInvited = true;
            this.m_btnInvite.enabled = false;
         }
      }
      
      private function onAddFriend(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = new PlayerData();
         _loc2_.id = this.m_playerData.playerId;
         _loc2_.name = this.m_playerData.playerName;
         this.m_btnAddFriend.enabled = false;
         OptionsControl.getInstance().addFriendHandler(_loc2_.name,_loc2_.id);
      }
   }
}

