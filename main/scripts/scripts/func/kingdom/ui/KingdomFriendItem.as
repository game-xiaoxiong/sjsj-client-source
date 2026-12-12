package func.kingdom.ui
{
   import data.PlayerData;
   import data.friendData.FriendRoleData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.other.OtherKingdomModule;
   import uiComponent.text.F_playerName;
   
   public class KingdomFriendItem
   {
      
      private var m_content:MovieClip;
      
      private var m_textPlayerName:F_playerName;
      
      private var m_mcIcon:MovieClip;
      
      private var m_mcIcon2:MovieClip;
      
      private var m_mcSos:MovieClip;
      
      private var m_currentFriendData:FriendRoleData;
      
      public function KingdomFriendItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_mcIcon2 = m_content["fla_mcIcon2"] as MovieClip;
         m_mcIcon2.gotoAndStop(1);
         m_mcIcon = m_content["fla_mcIcon"] as MovieClip;
         m_mcIcon.gotoAndStop(1);
         m_mcSos = m_content["fla_mcSos"] as MovieClip;
         m_textPlayerName = new F_playerName(m_content["fla_textPlayerName"] as TextField);
         m_content.buttonMode = true;
         m_content.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_currentFriendData)
         {
            _loc2_ = m_currentFriendData.getPlayerData();
            PlayerKingdomControl.getInstance().setFriendData(_loc2_);
            OtherKingdomModule.getInstance().openView(_loc2_.id);
         }
      }
      
      public function update(param1:FriendRoleData) : void
      {
         m_currentFriendData = param1;
         if(!param1)
         {
            this.m_content.visible = false;
            return;
         }
         this.m_content.visible = true;
         if(param1.sex == 0)
         {
            m_mcIcon2.visible = true;
            m_mcIcon.visible = false;
         }
         else
         {
            m_mcIcon2.visible = false;
            m_mcIcon.visible = true;
         }
         m_mcSos.visible = false;
         var _loc2_:PlayerData = param1.getPlayerData();
         this.m_textPlayerName.update(_loc2_);
      }
   }
}

