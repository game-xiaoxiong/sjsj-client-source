package ui.social.lists
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.RoleData;
   import data.friendData.FriendRoleData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.masterApprentice.MasterApprenticeSend;
   import ui.options.OptionsControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.HashMap;
   
   public class BlaList extends F_displayPlugin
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
      
      private var m_bla_list:HashMap;
      
      private var m_friendRoleData:FriendRoleData;
      
      private var m_back:F_button;
      
      private var m_mcHead:MovieClip;
      
      private var m_mode:int = 1;
      
      private var m_pendingPlayerId:int;
      
      public function BlaList(param1:MovieClip)
      {
         super(param1);
         m_frame = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_cha = new F_button(m_frame["fla_btnX"]);
         m_vip = m_frame["fla_mcVip"];
         m_nam = new F_label(m_frame["fla_txtName"]);
         m_lin = new F_label(m_frame["fla_textLine"]);
         m_lin.visible = false;
         m_mcHead = m_frame["fla_mcHead"];
         m_mcHead.gotoAndStop(1);
         m_mcHead.mouseEnabled = true;
         m_mcHead.mouseChildren = true;
         m_mcHead.buttonMode = true;
         m_bla_list = GameData.g_blackList;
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
         m_bla_list = GameData.g_blackList;
         m_friendRoleData = m_bla_list.getValue(param1);
         if(!m_friendRoleData)
         {
            m_frame.visible = false;
            return;
         }
         m_nam.text = m_friendRoleData.name;
         if(m_friendRoleData.VIPWeight > 0)
         {
            m_vip.visible = true;
         }
         else
         {
            m_vip.visible = false;
         }
         m_lin.text = m_friendRoleData.line.toString() + "  " + m_friendRoleData.sign;
         this.m_mcHead.gotoAndStop(this.m_friendRoleData.sex + 1);
      }
      
      public function updateData(param1:FriendRoleData) : void
      {
         if(!param1)
         {
            m_frame.visible = false;
            return;
         }
         m_frame.visible = true;
         m_friendRoleData = param1;
         m_nam.text = param1.name;
         m_vip.visible = param1.VIPWeight > 0;
         m_lin.text = param1.line.toString() + "  " + param1.sign;
         m_mcHead.gotoAndStop(param1.sex + 1);
      }
      
      public function openInit() : void
      {
      }
      
      private function onCha(param1:MouseEvent) : void
      {
         var _loc2_:RoleData = new RoleData();
         _loc2_.name = this.m_friendRoleData.name;
         _loc2_.classID = this.m_friendRoleData.classID;
         _loc2_.level = this.m_friendRoleData.level;
         _loc2_.id = this.m_friendRoleData.id;
         _loc2_.rid = this.m_friendRoleData.rid;
         _loc2_.sex = this.m_friendRoleData.sex;
         if(m_mode == 1)
         {
            OptionsControl.getInstance().delBlacklistHandler(_loc2_);
            return;
         }
         m_pendingPlayerId = _loc2_.id;
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack("移出后将收到该玩家的私信，确认操作？","提示",4,onConfirmRemoveDM);
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function onConfirmRemoveDM() : void
      {
         MasterApprenticeSend.sendSetDMsclosed(m_pendingPlayerId,0);
      }
      
      public function setMode(param1:int) : void
      {
         m_mode = param1;
      }
      
      private function initListerner() : void
      {
         m_cha.addDisObjectEventListener("click",onCha);
         this.m_mcHead.addEventListener("click",onShowClick);
      }
      
      public function updateGrids(param1:Event) : void
      {
      }
      
      private function onShowClick(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         var _loc3_:FriendRoleData = this.m_friendRoleData as FriendRoleData;
         var _loc2_:RoleData = new RoleData();
         _loc2_.classID = _loc3_.classID;
         _loc2_.level = _loc3_.level;
         _loc2_.name = _loc3_.name;
         _loc2_.id = _loc3_.id;
         _loc2_.rid = _loc3_.rid;
         _loc2_.sex = _loc3_.sex;
         OptionsControl.getInstance().showList(7,_loc2_);
      }
      
      private function removeListerner() : void
      {
         m_cha.removeDisObjectEventListener("click",onCha);
         this.m_mcHead.removeEventListener("click",onShowClick);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListerner();
      }
   }
}

