package ui.social
{
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import control.ui.ChatMessageControl;
   import control.ui.SocialControl;
   import data.IroleData;
   import data.PlayerData;
   import data.friendData.FriendRoleData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.OldPlayerBack.OldPlayerBackControl;
   import ui.options.OptionsControl;
   import ui.otherPlayerInfo.OtherPlayerInfoControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class FriendItem extends F_displayPlugin
   {
      
      private var m_frame:MovieClip;
      
      private var m_mcHead:MovieClip;
      
      private var m_line:F_label;
      
      private var m_nic:F_label;
      
      private var m_iconBitmap:ResetBitmap;
      
      private var m_vip:MovieClip;
      
      private var m_txtCamp:F_label;
      
      private var m_txtIntimacy:F_label;
      
      private var m_mcIntimacy:MovieClip;
      
      private var m_tip:F_itemTip;
      
      private var m_txtReLation:F_label;
      
      private var m_btnChat:F_button;
      
      private var m_btnOp:F_button;
      
      private var m_mcChat:MovieClip;
      
      private var m_friendRoleData:FriendRoleData;
      
      private var m_mcRelation:MovieClip;
      
      private var m_mcShiTu:MovieClip;
      
      private var m_txtRelationLvl:F_label;
      
      private var m_mcReturn:MovieClip;
      
      private var m_mcIsNew:MovieClip;
      
      private var m_btnNotes:SimpleButton;
      
      private var m_clickCallBack:Function;
      
      public function FriendItem(param1:MovieClip)
      {
         super(param1);
         m_frame = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_nic = new F_label(m_frame["fla_txtName"]);
         m_line = new F_label(m_frame["fla_txtLine"]);
         m_txtCamp = new F_label(m_frame["fla_txtCampName"]);
         m_mcIntimacy = m_frame["fla_mcIntimacy"];
         m_txtIntimacy = new F_label(m_mcIntimacy["fla_txtIntimacy"]);
         m_txtReLation = new F_label(m_frame["fla_txtRelation"]);
         m_vip = m_frame["fla_mcGp"] as MovieClip;
         m_mcChat = m_frame["fla_mcChat"];
         m_mcChat.visible = false;
         m_mcChat.buttonMode = true;
         m_txtRelationLvl = new F_label(m_mcIntimacy["fla_txtRelationLvl"]);
         m_mcShiTu = m_mcIntimacy["fla_mcShiTu"];
         m_mcRelation = m_mcIntimacy["fla_mcRelation"];
         m_mcReturn = m_frame["fla_mcReturn"];
         m_mcIsNew = m_frame["fla_mcIsNew"];
         m_mcReturn.visible = false;
         m_mcIsNew.visible = false;
         m_btnNotes = m_frame["fla_btnNotes"];
         m_btnNotes.addEventListener("click",editNotesClick);
         m_tip = new F_itemTip(m_mcIntimacy);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "亲密度说明：\n1、互相添加成为好友后开始计算亲密度\n2、可通过赠送道具(每个好友每天限10次)或以下方式提升亲密度:\n组队通关非远航副本+4点(每天最高上限: 50)\n组队通关远航副本+2点 (每天最高上限: 50)\n每天首次私聊对方+1点\n3、删除好友后亲密度将会清零，请谨慎删除";
         m_iconBitmap = new ResetBitmap();
         m_vip.addChild(m_iconBitmap);
         m_mcHead = m_frame["fla_mcHead"];
         m_mcHead.gotoAndStop(1);
         m_btnChat = new F_button(m_frame["fla_btnChat"]);
         m_btnOp = new F_button(m_frame["fla_btnOp"]);
         initListerner();
      }
      
      private function editNotesClick(param1:MouseEvent) : void
      {
         SocialControl.getInstance().openEditPanel(this.m_friendRoleData.id);
      }
      
      private function onShowClick(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         var _loc3_:FriendRoleData = this.m_friendRoleData as FriendRoleData;
         var _loc2_:PlayerData = _loc3_.getPlayerData();
         _loc2_.name = _loc3_.name;
         if(OldPlayerBackControl.getInstance().isJustClickFriendBtn == true)
         {
            SocialControl.getInstance().openOrCloseSocialPanel();
            OldPlayerBackControl.getInstance().chooseFriend(_loc2_);
            return;
         }
         OptionsControl.getInstance().showList(5,_loc2_);
      }
      
      public function update(param1:int, param2:FriendRoleData) : void
      {
         if(!param2)
         {
            m_frame.visible = false;
            return;
         }
         m_frame.visible = true;
         m_friendRoleData = param2;
         m_vip.filters = null;
         if(m_friendRoleData.VIPWeight > 0)
         {
            m_vip.visible = true;
            m_iconBitmap.getBitmapDataByStr(GPControl.getInstance().getGPIcon(m_friendRoleData.VIPWeight,1));
         }
         else
         {
            m_vip.visible = false;
         }
         var _loc3_:String = m_friendRoleData.name;
         if(m_friendRoleData.notes != "")
         {
            _loc3_ = m_friendRoleData.notes;
         }
         switch(int(m_friendRoleData.relation) - 3)
         {
            case 0:
               this.m_nic.htmlText = "<font color=\'#FF0066\'>" + _loc3_ + "</font>";
               break;
            case 1:
               this.m_nic.htmlText = "<font color=\'#9900CC\'>" + _loc3_ + "</font>";
               break;
            case 2:
               this.m_nic.htmlText = "<font color=\'#00CC00\'>" + _loc3_ + "</font>";
               break;
            default:
               this.m_nic.htmlText = _loc3_;
         }
         this.m_mcHead.gotoAndStop(m_friendRoleData.sex + 1);
         m_btnNotes.x = this.m_nic.x + this.m_nic.textField.textWidth + 5;
         if(m_friendRoleData.online == 1)
         {
            this.m_mcHead.filters = null;
         }
         else
         {
            this.m_mcHead.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(m_friendRoleData.line > 0)
         {
            this.m_line.text = m_friendRoleData.line.toString() + " 线";
         }
         else
         {
            this.m_line.text = " ";
         }
         this.m_txtReLation.text = m_friendRoleData.getRelationDesc();
         this.m_txtCamp.text = m_friendRoleData.campName;
         this.m_txtIntimacy.text = m_friendRoleData.intimacy.toString();
         switch(int(m_friendRoleData.relation) - 3)
         {
            case 0:
               this.m_mcRelation.gotoAndStop(3);
               this.m_txtRelationLvl.htmlText = "<font color=\'#cb0675\'>Lv." + m_friendRoleData.relationLv + "</font>";
               break;
            case 1:
               this.m_mcRelation.gotoAndStop(4);
               this.m_txtRelationLvl.htmlText = "<font color=\'#cc0513\'>Lv." + m_friendRoleData.relationLv + "</font>";
               break;
            case 2:
               this.m_mcRelation.gotoAndStop(5);
               this.m_txtRelationLvl.htmlText = "<font color=\'#1406cb\'>Lv." + m_friendRoleData.relationLv + "</font>";
               break;
            default:
               this.m_mcRelation.gotoAndStop(1);
               this.m_txtRelationLvl.htmlText = "";
         }
         updateChat();
         this.m_mcShiTu.visible = m_friendRoleData.masterOrApprentice > 0;
         if(m_friendRoleData.masterOrApprentice > 0)
         {
            this.m_mcShiTu.gotoAndStop(m_friendRoleData.masterOrApprentice);
         }
         this.m_mcIsNew.visible = m_friendRoleData.isNew == 1;
         this.m_mcReturn.visible = m_friendRoleData.isReturn == 1;
         if(this.m_mcIsNew.visible && this.m_mcReturn.visible)
         {
            this.m_mcReturn.x = 139;
         }
         else
         {
            this.m_mcIsNew.x = 116;
         }
      }
      
      public function updateChat() : void
      {
         this.m_mcChat.visible = ChatMessageControl.getInstance().getMessage(m_friendRoleData.name);
         this.m_btnChat.visible = !ChatMessageControl.getInstance().getMessage(m_friendRoleData.name);
      }
      
      private function onChat(param1:MouseEvent) : void
      {
         var _loc2_:IroleData = new PlayerData();
         _loc2_.id = m_friendRoleData.id;
         OtherPlayerInfoControl.getInstance().showPlayerInfo(_loc2_,1);
         ChatMessageControl.getInstance().openWindow(m_friendRoleData.name,m_friendRoleData.id);
         this.m_btnChat.visible = true;
         this.m_mcChat.visible = false;
      }
      
      private function initListerner() : void
      {
         m_btnChat.addDisObjectEventListener("click",onChat);
         m_btnOp.addEventListener("click",onShowClick);
         m_mcChat.addEventListener("click",onChat);
      }
      
      private function removeListerner() : void
      {
         m_btnChat.removeDisObjectEventListener("click",onChat);
         m_btnOp.removeDisObjectEventListener("click",onShowClick);
         m_mcChat.removeDisObjectEventListener("click",onChat);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListerner();
      }
   }
}

