package ui.social
{
   import cfg.Global;
   import control.catchCat.CatchCatModule;
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import control.ui.SocialControl;
   import data.GameData;
   import data.ServerList;
   import data.friendData.FriendRoleData;
   import data.vip.VipLevelXmlData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.VeteranReturn.VeteranReturnCallback;
   import net.protocol.chat.Send;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.component.TextInput;
   import wx.events.ItemClickEvent;
   
   public final class FriendPanel
   {
      
      private var m_bg:MovieClip;
      
      private var m_input:TextInput;
      
      private var m_tabBar:F_tabBar;
      
      private var m_add:F_button;
      
      private var m_inv:F_button;
      
      private var m_fri:F_button;
      
      private var m_friVal:F_label;
      
      private var m_blaVal:F_label;
      
      private var m_friNum:F_button;
      
      private var m_blaNum:F_button;
      
      private var m_rec:F_button;
      
      private var m_friList:FriendItemList;
      
      private var m_icon0:MovieClip;
      
      private var m_icon1:MovieClip;
      
      private var m_line:F_label;
      
      private var m_nic:F_label;
      
      private var m_mainFrm:MovieClip;
      
      private var m_list:F_button;
      
      private var m_grp:F_button;
      
      private var m_apply:F_button;
      
      private var m_vip:MovieClip;
      
      private var m_iconBitmap:ResetBitmap;
      
      private var m_Vetage:MovieClip;
      
      private var m_mcIsNew:MovieClip;
      
      private var m_Chitage:MovieClip;
      
      private var m_mcHead:MovieClip;
      
      private var m_btnReward:SimpleButton;
      
      private var m_mcRewardRed:MovieClip;
      
      private var m_mcApplyRed:MovieClip;
      
      private var num:int;
      
      public function FriendPanel(param1:MovieClip)
      {
         super();
         m_bg = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         CatchCatModule.getInstance().pushMovieClip(6,m_bg["fla_mcCatchCatGreenMagpie"]);
         m_add = new F_button(m_bg["fla_btnAdd"]);
         m_inv = new F_button(m_bg["fla_btnInvite"]);
         m_apply = new F_button(m_bg["fla_btnApply"]);
         m_inv.visible = false;
         m_tabBar = new F_tabBar();
         m_tabBar.pushButton(m_fri);
         m_tabBar.pushButton(m_rec);
         m_tabBar.pushButton(m_grp);
         m_Vetage = m_bg["fla_mcVeteranTage"];
         m_Chitage = m_bg["fla_mcChivalrous"];
         m_mcIsNew = m_bg["fla_mcIsNew"];
         if(VeteranReturnCallback.isflag == 0)
         {
            m_Vetage.visible = false;
            m_Chitage.visible = false;
         }
         else if(VeteranReturnCallback.isReturn == 1)
         {
            m_Vetage.visible = true;
            m_Chitage.visible = false;
         }
         else
         {
            m_Vetage.visible = false;
            m_Chitage.visible = true;
         }
         m_mcIsNew.visible = GameData.me.isNew == 1;
         if(m_mcIsNew.visible && (m_Vetage.visible || m_Chitage.visible))
         {
            m_mcIsNew.x = 160;
            m_Vetage.x = 122;
            m_Chitage.x = 122;
         }
         m_friList = new FriendItemList(m_bg["fla_mcFrilist"]);
         m_friNum = new F_button(m_bg["fla_btnFriNum"]);
         m_blaNum = new F_button(m_bg["fla_btnBlaNum"]);
         m_friVal = new F_label(m_bg["fla_textFriNum"]);
         m_blaVal = new F_label(m_bg["fla_textBlaNum"]);
         m_blaVal.visible = false;
         m_iconBitmap = new ResetBitmap();
         m_friNum.button.enabled = false;
         var _loc1_:MovieClip = m_bg["fla_mcInfo"];
         m_line = new F_label(_loc1_["fla_txtLine"]);
         m_nic = new F_label(_loc1_["fla_txtName"]);
         m_mcHead = _loc1_["fla_mcHead"];
         onPlayerSexChanged(null);
         m_vip = _loc1_["fla_mcGp"] as MovieClip;
         m_vip.addChild(m_iconBitmap);
         m_nic.text = GameData.me.name;
         m_line.text = ServerList.lineId + "线";
         m_mcRewardRed = _loc1_["fla_mcRewardRed"];
         m_mcRewardRed.visible = false;
         m_btnReward = _loc1_["fla_btnReward"];
         m_btnReward.addEventListener("click",onRewardClick);
         m_mcApplyRed = m_bg["fla_mcApplyRed"];
         m_mcApplyRed.visible = false;
         Global.g_LocalEvents.addEventListener("PLAYER_SEX_CHANGED",onPlayerSexChanged);
      }
      
      private function onRewardClick(param1:MouseEvent) : void
      {
         SocialControl.getInstance().openRelationRewardPanel();
      }
      
      private function onPlayerSexChanged(param1:LocalEvent) : void
      {
         m_mcHead.gotoAndStop(GameData.me.sex + 1);
      }
      
      public function updatePanel() : void
      {
         this.updateGPStatus();
         if(m_friList)
         {
            m_friList.resetList();
         }
         this.checkRewardRed();
         this.checkFriendApplyRed();
      }
      
      public function updateGPStatus() : void
      {
         var _loc1_:int = 0;
         var _loc3_:VipLevelXmlData = null;
         this.addEvent();
         var _loc2_:int = 80;
         if(!GPControl.getInstance().IAmGP)
         {
            m_vip.visible = false;
         }
         else
         {
            m_iconBitmap.getBitmapDataByStr(GPControl.getInstance().getMyGPIcon(1));
         }
         if(GameData.me.vipStatus == 1)
         {
            m_vip.filters = [];
            _loc1_ = int(GameData.me.vipLevel);
            _loc3_ = GameData.g_vipLvKeyBox.getValue(_loc1_);
            if(_loc3_)
            {
               _loc2_ = _loc3_.friendMax;
            }
         }
         else
         {
            m_vip.filters = ColorTool.FILTER_GREY_COLOR;
         }
         m_friVal.text = GameData.g_friendList.size().toString() + "/" + _loc2_;
         m_blaVal.text = GameData.g_blackList.size().toString();
      }
      
      private function addEvent() : void
      {
         m_friList.initListerner();
         m_apply.addEventListener("click",this.onApplyClick);
         this.m_add.addEventListener("click",this.onSearchFriend);
         this.m_tabBar.addEventListener("itemClick",onItemClick);
         this.m_blaNum.addDisObjectEventListener("click",this.onBla);
         Global.g_LocalEvents.addEventListener("CHANGE_LINE",onChangeLine);
         Global.g_LocalEvents.addEventListener("friend_list_update",this.updateList,false,0,true);
         Global.g_LocalEvents.addEventListener("friend_delete",this.updateList,false,0,true);
         Global.g_LocalEvents.addEventListener("friend_list_add",this.updateList,false,0,true);
         Global.g_LocalEvents.addEventListener("recent_list_update",this.updateList,false,0,true);
         Global.g_LocalEvents.addEventListener("friend_online_update",this.updateList,false,0,true);
         Global.g_LocalEvents.addEventListener("black_list_update",this.updateList,false,0,true);
         Global.g_LocalEvents.addEventListener("new_list_update",this.updateList,false,0,true);
      }
      
      private function removeEvent() : void
      {
         m_friList.removeListener();
         m_apply.removeEventListener("click",this.onApplyClick);
         this.m_add.removeEventListener("click",this.onSearchFriend);
         this.m_tabBar.removeEventListener("itemClick",onItemClick);
         this.m_blaNum.removeDisObjectEventListener("click",this.onBla);
         Global.g_LocalEvents.removeEventListener("CHANGE_LINE",onChangeLine);
         Global.g_LocalEvents.removeEventListener("friend_list_update",this.updateList);
         Global.g_LocalEvents.removeEventListener("friend_delete",this.updateList);
         Global.g_LocalEvents.removeEventListener("friend_list_add",this.updateList);
         Global.g_LocalEvents.removeEventListener("friend_online_update",this.updateList);
         Global.g_LocalEvents.removeEventListener("recent_list_update",this.updateList);
         Global.g_LocalEvents.removeEventListener("black_list_update",this.updateList);
         Global.g_LocalEvents.removeEventListener("new_list_update",this.updateList);
      }
      
      private function onDelect(param1:MouseEvent) : void
      {
         var _loc3_:String = "确定清除好友列表中" + num + "个有违规名字的好友吗？";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",4,onOK);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function onOK() : void
      {
         Send.requestClearList();
      }
      
      private function onChangeLine(param1:LocalEvent) : void
      {
         m_line.text = ServerList.lineId + "线";
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         m_friList.setType(param1.index - 1);
      }
      
      public function updateChat() : void
      {
         m_friList.updateChat();
      }
      
      private function updateList(param1:Event) : void
      {
         switch(param1.type)
         {
            case "friend_list_add":
            case "friend_delete":
               m_friVal.text = GameData.g_friendList.size().toString();
            case "friend_list_update":
            case "friend_online_update":
            case "recent_list_update":
            case "new_list_update":
               m_friList.resetList();
               break;
            case "black_list_update":
               m_blaVal.text = GameData.g_blackList.size().toString();
         }
         this.checkFriendApplyRed();
      }
      
      private function onApplyClick(param1:MouseEvent) : void
      {
         SocialControl.getInstance().openFriendApplyPanel();
      }
      
      private function onSearchFriend(param1:MouseEvent) : void
      {
         SocialControl.getInstance().openOrCloseRoleFindPandel(0);
      }
      
      private function onBla(param1:MouseEvent) : void
      {
         SocialControl.getInstance().openOrCloseBlaPandel();
      }
      
      public function openInit() : void
      {
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_bg.visible = param1;
         if(param1)
         {
            m_friList.resetList();
         }
      }
      
      public function checkRewardRed() : void
      {
         this.m_mcRewardRed.visible = SocialControl.getInstance().checkRelationRewardRed();
      }
      
      public function checkFriendApplyRed() : void
      {
         var _loc1_:Boolean = GameData.g_newList.values() && GameData.g_newList.values().length > 0 || SocialControl.getInstance().relationApplyList.length > 0;
         this.m_mcApplyRed.visible = _loc1_;
      }
      
      private function checkRewardHasGet(param1:int) : Boolean
      {
         var _loc2_:Array = SocialControl.getInstance().relationRewardData;
         if(_loc2_[param1])
         {
            return true;
         }
         return false;
      }
      
      private function checkRewardCanGet(param1:Object) : Boolean
      {
         var _loc5_:FriendRoleData = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = int(param1["Type"]);
         var _loc8_:int = int(param1["Level"]);
         var _loc4_:int = int(param1["Num"]);
         var _loc2_:Array = GameData.g_friendList.values();
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc5_ = _loc2_[_loc7_];
            if(_loc5_.relation == _loc3_ && _loc5_.relationLv >= _loc8_)
            {
               _loc6_++;
            }
            if(_loc6_ >= _loc4_)
            {
               break;
            }
            _loc7_++;
         }
         return false;
      }
   }
}

