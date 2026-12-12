package ui.roleFind.lists
{
   import data.GameData;
   import data.friendData.FriendRoleData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import net.protocol.chat.Send;
   import ui.base.*;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.HashMap;
   
   public class RolList extends F_displayPlugin
   {
      
      private var m_frame:MovieClip;
      
      private var m_text:F_label;
      
      private var m_select:Boolean;
      
      private var m_currPoint:int;
      
      private var m_evaluate:Array;
      
      private var m_cha:F_button;
      
      private var m_nam:F_label;
      
      private var m_icon:F_absGrid;
      
      private var m_icon1:F_absGrid;
      
      private var m_vip:MovieClip;
      
      private var m_lin:F_label;
      
      private var m_nex:F_button;
      
      private var m_pre:F_button;
      
      private var m_chats:Array;
      
      private var m_icons:Array;
      
      private var m_vips:Array;
      
      private var m_nams:Array;
      
      private var m_lins:Array;
      
      private var m_rec_list:HashMap;
      
      private var m_friendRoleData:FriendRoleData;
      
      protected var m_showButton:SjTextShapeButton;
      
      protected var _data:Object;
      
      public function RolList(param1:MovieClip)
      {
         super(param1);
         m_frame = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_cha = new F_button(m_frame["fla_btnAdd"]);
         m_icon = new F_absGrid(1,m_frame["fla_mcIcon"]);
         m_icon1 = new F_absGrid(1,m_frame["fla_mcIcon"]);
         m_vip = m_frame["fla_mcVip"];
         m_nam = new F_label(m_frame["fla_textNic"]);
         m_lin = new F_label(m_frame["fla_textDesc"]);
         m_rec_list = GameData.g_recList;
         m_icon.buttonMode = false;
         initListerner();
      }
      
      public function update(param1:String) : void
      {
         if(param1 == null)
         {
            m_frame.visible = false;
            return;
         }
         m_frame.visible = true;
         m_friendRoleData = m_rec_list.getValue(param1);
         m_nam.text = m_friendRoleData.name;
         if(m_friendRoleData.VIPLevel > 0 && m_friendRoleData.VIPState > 0)
         {
            m_vip.visible = true;
         }
         else
         {
            m_vip.visible = false;
         }
         m_lin.text = m_friendRoleData.line.toString() + "  " + m_friendRoleData.sign;
         if(this.m_friendRoleData.sex == 0)
         {
            m_icon.visible = false;
            m_icon1.visible = true;
         }
         else
         {
            m_icon1.visible = false;
            m_icon.visible = true;
         }
      }
      
      public function openInit() : void
      {
      }
      
      private function onAdd(param1:MouseEvent) : void
      {
         if(this.m_nam.text == "")
         {
            return;
         }
         Send.findFriendByName(this.m_nam.text);
      }
      
      public function onAddAll() : void
      {
         if(this.m_nam.text == "")
         {
            return;
         }
         Send.findFriendByName(this.m_nam.text);
      }
      
      private function initListerner() : void
      {
         m_cha.addDisObjectEventListener("click",onAdd);
      }
      
      public function updateGrids(param1:Event) : void
      {
      }
      
      private function removeListerner() : void
      {
         m_cha.removeDisObjectEventListener("click",onAdd);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListerner();
      }
   }
}

