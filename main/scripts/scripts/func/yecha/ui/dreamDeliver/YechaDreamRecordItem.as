package func.yecha.ui.dreamDeliver
{
   import control.ui.SocialControl;
   import data.PlayerData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.other.OtherKingdomModule;
   import func.weddingSnow.WeddingSnowControl;
   import func.weddingSnow.data.WeddingFixShipData;
   import render.role.PlayerFashion;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class YechaDreamRecordItem extends CommonSubUI
   {
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_txtName:TextField;
      
      private var m_btnFriend:MovieClip;
      
      private var m_btnVisit:SimpleButton;
      
      private var m_holder:MovieClip;
      
      private var m_playerData:PlayerData;
      
      public function YechaDreamRecordItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_playerFashion = new PlayerFashion();
         m_holder = m_content["fla_mcLittleHead"]["fla_mcPlayerHeadHolder"];
         m_holder.addChild(m_playerFashion);
         m_txtName = m_content["fla_txtName"];
         m_btnFriend = m_content["fla_btnFriend"];
         m_btnFriend.buttonMode = true;
         m_btnVisit = m_content["fla_btnVisit"];
         m_btnFriend.addEventListener("click",addFriend);
         m_btnVisit.addEventListener("click",visitSb);
      }
      
      private function visitSb(param1:MouseEvent) : void
      {
         m_parentPanel.hide();
         PlayerKingdomControl.getInstance().setFriendData(m_playerData);
         OtherKingdomModule.getInstance().openView(m_playerData.id);
      }
      
      private function addFriend(param1:MouseEvent) : void
      {
         SocialControl.tryToAddAFriend(m_playerData);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc1_:WeddingFixShipData = WeddingSnowControl.getInstance().dataFixShip;
         if(_loc1_.showPlayerVec.length >= m_cfgIndex)
         {
            m_playerData = _loc1_.showPlayerVec[m_cfgIndex - 1];
            m_txtName.text = m_playerData.name;
            m_playerFashion.reset(m_playerData);
            visible = true;
         }
         else
         {
            visible = false;
         }
      }
   }
}

