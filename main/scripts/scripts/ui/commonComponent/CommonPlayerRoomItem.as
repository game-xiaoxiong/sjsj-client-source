package ui.commonComponent
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.PlayerData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import render.role.PlayerFashionWithTalk;
   import wx.core.UIComponent;
   
   public class CommonPlayerRoomItem extends CommonSubUI
   {
      
      private var m_playerData:PlayerData;
      
      private var m_txtName:TextField;
      
      private var m_mcPlayerHolder:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_txtAvatarLevel:TextField;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_playerFashion:PlayerFashionWithTalk;
      
      public function CommonPlayerRoomItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function get playerData() : PlayerData
      {
         return m_playerData;
      }
      
      public function set playerData(param1:PlayerData) : void
      {
         m_playerData = param1;
         updateAvatar();
         updatePlayerFashion();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtName = m_content["fla_txtName"];
         m_mcPlayerHolder = m_content["fla_mcPlaceHolder"];
         m_txtAvatarLevel = m_content["fla_mcPlayerSoul"]["fla_textLevel"];
         m_mcAvatarHolder = m_content["fla_mcPlayerSoul"]["fla_mcAvatarHolder"];
         m_soulAvatar = new ResetBitmap();
         m_mcAvatarHolder.addChild(m_soulAvatar);
         this.m_playerFashion = new PlayerFashionWithTalk();
         m_playerFashion.setNationIconPosition(-4,-10);
         this.m_mcPlayerHolder.addChild(this.m_playerFashion);
         this.m_playerFashion.setMask(this.m_content["fla_mcCardMask"]);
      }
      
      private function updateAvatar() : void
      {
         var _loc1_:String = DataSoulAvatarControl.getInstance().getAvatarName(m_playerData.soulID);
         m_soulAvatar.getBitmapDataByStr(_loc1_);
         m_txtAvatarLevel.text = "Lv." + m_playerData.level.toString();
         m_txtName.text = m_playerData.name;
      }
      
      private function updatePlayerFashion() : void
      {
         this.m_playerFashion.reset(this.m_playerData);
      }
   }
}

