package ui.roleFind
{
   import cfg.Global;
   import control.ui.SocialControl;
   import data.GameData;
   import data.friendData.FriendRoleData;
   import data.vip.VipLevelXmlData;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import net.protocol.chat.Send;
   import ui.base.UIFactory;
   import ui.base.XyTextButton;
   import ui.base.XyTextInput;
   import ui.prompt.PromptControl;
   import ui.roleFind.lists.RolList;
   import ui.roleFind.lists.RoleList;
   import uiComponent.button.F_button;
   import uiComponent.text.F_textInput;
   import uiComponent.window.F_window;
   import utils.HashMap;
   import wx.component.Label;
   
   public class PanelRoleFind extends F_window
   {
      
      private const INIT_STR:String = "输入玩家昵称";
      
      private var m_nickname:Label;
      
      private var m_input:XyTextInput;
      
      private var m_add:F_button;
      
      private var m_close:F_button;
      
      private var m_add2:F_button;
      
      private var m_next:F_button;
      
      private var m_submit:XyTextButton;
      
      private var m_addfriend:XyTextButton;
      
      private var m_bg:MovieClip;
      
      private var m_list:RoleList;
      
      private var m_nick:F_textInput;
      
      private var m_inv:F_button;
      
      private var m_roleList:HashMap;
      
      private var m_item0:RolList;
      
      private var m_item1:RolList;
      
      private var m_item2:RolList;
      
      private var m_item3:RolList;
      
      private var m_item4:RolList;
      
      private var m_item5:RolList;
      
      private var m_items:Array;
      
      private var m_end:int = 6;
      
      private var m_key:Array;
      
      public var m_action:int = -1;
      
      public function PanelRoleFind()
      {
         super();
         this.moveable = false;
         this.init();
         m_mainView.x = 60;
         m_mainView.y = -20;
      }
      
      public function init() : void
      {
         initUI();
         this.m_add.addEventListener("click",this.read_first);
         this.m_close.addDisObjectEventListener("click",onClose);
      }
      
      protected function initUI() : void
      {
         if(!m_mainView)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_FindPanel") as MovieClip;
         }
         m_nick = new F_textInput(m_mainView["fla_textNic"]);
         m_add = new F_button(m_mainView["fla_btnAdd"]);
         m_add2 = new F_button(m_mainView["fla_btnAdd2"]);
         m_next = new F_button(m_mainView["fla_btnNext"]);
         m_close = new F_button(m_mainView["fla_btnClose"]);
         m_inv = new F_button(m_mainView["fla_btnInv"]);
         m_item0 = new RolList(m_mainView["fla_mcItem0"]);
         m_item1 = new RolList(m_mainView["fla_mcItem1"]);
         m_item2 = new RolList(m_mainView["fla_mcItem2"]);
         m_item3 = new RolList(m_mainView["fla_mcItem3"]);
         m_item4 = new RolList(m_mainView["fla_mcItem4"]);
         m_item5 = new RolList(m_mainView["fla_mcItem5"]);
         m_items = [];
         m_items.push(m_item0,m_item1,m_item2,m_item3,m_item4,m_item5);
         var _loc1_:Bitmap = UIFactory.getBitmap("SJ_GPAdv_AddFriend");
         _loc1_.x = 28;
         _loc1_.y = 163;
         m_mainView.addChild(_loc1_);
         m_inv.addDisObjectEventListener("click",onInv);
         m_next.addDisObjectEventListener("click",onNext);
         m_add2.addDisObjectEventListener("click",onAdd2);
         addChild(m_mainView);
         this.m_nick.textField.addEventListener("focusIn",this.onFocusInHandler);
         this.m_nick.textField.addEventListener("focusOut",this.onFocusOutHandler);
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredHeight = m_mainView.height;
         measuredWidth = m_mainView.width;
      }
      
      public function onAdd2(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_end)
         {
            m_items[_loc2_].onAddAll();
            _loc2_++;
         }
      }
      
      public function onNext(param1:MouseEvent) : void
      {
         Send.readyReclist();
      }
      
      public function openInit() : void
      {
         var _loc1_:* = null;
         var _loc2_:int = 0;
         this.m_roleList = GameData.g_recList;
         m_key = this.m_roleList.keys();
         while(_loc2_ < m_end)
         {
            m_items[_loc2_].visible = true;
            m_items[_loc2_].update(m_key[_loc2_]);
            _loc2_++;
         }
         m_nick.text = "";
         resDefault();
      }
      
      public function onInv(param1:MouseEvent) : void
      {
         SocialControl.getInstance().openOrCloseInvPandel(0);
      }
      
      override protected function createChildren() : void
      {
         if(!m_mainView)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_FindPanel") as MovieClip;
         }
         super.createChildren();
         this.m_nickname = new Label();
         this.m_nickname.fontSize = 13;
         this.m_nickname.text = "角色名:";
         this.m_nickname.fontColor = 16777215;
         this.m_input = new XyTextInput();
         this.m_input.text = "输入玩家昵称";
         this.m_input.fontColor = 16777215;
         this.m_input.fontSize = 13;
         this.m_input.addEventListener("keyDown",this.onKeyDownHandler);
         this.m_submit = new XyTextButton();
         this.m_submit.labelText = "搜索";
         this.m_addfriend = new XyTextButton();
         this.m_addfriend.labelText = "加为好友";
         this.m_addfriend.enabled = false;
         this.m_list = new RoleList();
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         this.m_nickname.setActualSize(50,23);
         this.m_nickname.move(4,5);
         this.m_input.setActualSize(97,23);
         this.m_input.move(this.m_nickname.x + this.m_nickname.width + 6,5);
         this.m_submit.move(this.m_input.x + this.m_input.width + 6,5);
         this.m_submit.setActualSize(40,20);
         this.m_list.x = 12;
         this.m_list.y = this.m_input.y + this.m_input.height + 5;
         this.m_addfriend.move(40,this.m_list.y + 50 + 6);
         this.m_addfriend.setActualSize(60,20);
      }
      
      public function setWinType(param1:int) : void
      {
         this.m_action = param1;
      }
      
      private function select_input(param1:Event) : void
      {
         removeEventListener("addedToStage",this.select_input);
         this.m_nick.text = "输入玩家昵称";
         this.m_nick.setSelection(0,"输入玩家昵称".length);
         this.m_nick.addEventListener("click",this.clear_input);
      }
      
      private function clear_input(param1:Event) : void
      {
         this.m_nick.text = "";
         this.m_nick.removeEventListener("click",this.clear_input,false);
      }
      
      private function onFocusOutHandler(param1:FocusEvent) : void
      {
         if(Global.g_Stage.focus == this.m_nick.textField)
         {
            Global.g_Stage.focus = null;
         }
         if(this.m_nick.text == "")
         {
            this.resDefault();
         }
      }
      
      public function resDefault() : void
      {
         this.m_nick.text = "输入玩家昵称";
         this.m_nick.textField.textColor = 6710886;
      }
      
      private function onFocusInHandler(param1:FocusEvent) : void
      {
         if(this.m_nick.text == "输入玩家昵称")
         {
            this.clearBeforeWriteMsg();
         }
         this.m_nick.textField.textColor = 0;
      }
      
      public function clearBeforeWriteMsg() : void
      {
         this.m_nick.text = "";
         this.m_nick.textField.textColor = 0;
         this.m_nick.setSelection(0,0);
      }
      
      private function read_first(param1:MouseEvent) : void
      {
         this.findFriend();
      }
      
      private function findFriend() : void
      {
         if(this.m_nick.text == "输入玩家昵称")
         {
            return;
         }
         if(this.m_nick.text == "")
         {
            PromptControl.getInstance().autoDestroyText("请输入要查询的玩家昵称");
            return;
         }
         this.update_list(null);
         Send.findFriendByName(this.m_nick.text);
      }
      
      private function onKeyDownHandler(param1:KeyboardEvent) : void
      {
         if(param1.keyCode != 27)
         {
            if(param1.keyCode == 13)
            {
               this.findFriend();
            }
            param1.stopPropagation();
         }
      }
      
      public function update_list(param1:FriendRoleData) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:VipLevelXmlData = null;
         if(param1 != null)
         {
            this.m_list.data = param1;
            this.m_addfriend.enabled = true;
            _loc3_ = int(GameData.g_friendList.values().length);
            _loc4_ = 100;
            if(_loc3_ > 100)
            {
               if(GameData.me.vipStatus == 1)
               {
                  _loc2_ = int(GameData.me.vipLevel);
                  _loc5_ = GameData.g_vipLvKeyBox.getValue(_loc2_);
                  if(_loc5_)
                  {
                     _loc4_ = _loc5_.friendMax;
                  }
               }
               if(_loc3_ >= _loc4_)
               {
                  PromptControl.getInstance().autoDestroyText("添加失败，您的好友数量已经达到上限。");
                  return;
               }
            }
         }
         else
         {
            this.m_list.data = null;
            this.m_addfriend.enabled = false;
         }
      }
      
      public function refreshList() : void
      {
         if(this.m_list)
         {
            this.m_list.destroy();
         }
      }
      
      public function onClose(param1:MouseEvent) : void
      {
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeEventListener("addedToStage",this.select_input);
         m_inv.removeDisObjectEventListener("click",onInv);
         m_next.removeDisObjectEventListener("click",onNext);
         m_add2.removeDisObjectEventListener("click",onAdd2);
         this.m_addfriend.enabled = false;
         this.m_list.destroy();
      }
      
      override public function show() : void
      {
         super.show();
         initListener();
      }
      
      private function initListener() : void
      {
         addEventListener("addedToStage",select_input);
         m_inv.addDisObjectEventListener("click",onInv);
         m_next.addDisObjectEventListener("click",onNext);
         m_add2.addDisObjectEventListener("click",onAdd2);
      }
   }
}

