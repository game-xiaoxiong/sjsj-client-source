package func.halloween2013.ui.rank
{
   import data.GameData;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.donateRank.KingdomDonateControl;
   import func.kingdom.donateRank.OneDonateData;
   import func.kingdom.other.OtherKingdomModule;
   import net.protocol.chat.Send;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   
   public class TroubleRankItem
   {
      
      private var m_content:MovieClip;
      
      private var m_data:OneDonateData;
      
      private var m_playerData:PlayerData;
      
      private var m_avatarBoy:MovieClip;
      
      private var m_avatarGirl:MovieClip;
      
      private var m_playerName:F_playerName;
      
      private var m_txtCount:F_label;
      
      private var m_btnFriend:SimpleButton;
      
      private var m_btnView:SimpleButton;
      
      public function TroubleRankItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_playerData = new PlayerData();
         m_avatarBoy = m_content["fla_mcIcon0"] as MovieClip;
         m_avatarGirl = m_content["fla_mcIcon1"] as MovieClip;
         m_playerName = new F_playerName(m_content["fla_txtName"] as TextField);
         m_txtCount = new F_label(m_content["fla_txtCount"] as TextField);
         m_btnFriend = m_content["fla_btnFriend"] as SimpleButton;
         m_btnFriend.addEventListener("click",onFriend);
         m_btnView = m_content["fla_btnView"] as SimpleButton;
         m_btnView.addEventListener("click",onView);
      }
      
      private function onFriend(param1:MouseEvent) : void
      {
         m_btnFriend.visible = false;
         Send.findFriendByName(m_data.name);
      }
      
      private function onView(param1:MouseEvent) : void
      {
         PlayerKingdomControl.getInstance().setFriendData(m_playerData);
         OtherKingdomModule.getInstance().openView(m_data.pid);
      }
      
      public function update(param1:int) : void
      {
         m_data = KingdomDonateControl.getInstance().getDonateInfoByIndex(param1);
         if(!m_data)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         if(m_data.sex == 0)
         {
            m_avatarGirl.visible = true;
            m_avatarBoy.visible = false;
         }
         else
         {
            m_avatarGirl.visible = false;
            m_avatarBoy.visible = true;
         }
         m_playerData.id = m_data.pid;
         m_playerData.name = m_data.name;
         m_playerData.vipStatus = m_data.isVip;
         m_playerData.vipLevel = m_data.vipLevel;
         m_playerName.update(m_playerData);
         m_txtCount.text = m_data.times.toString();
         if(GameData.g_friendList.getValue(m_data.name))
         {
            m_btnFriend.visible = false;
         }
         else
         {
            m_btnFriend.visible = true;
         }
      }
   }
}

