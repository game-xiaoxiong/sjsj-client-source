package ui.messageWindow.chat
{
   import cfg.*;
   import data.*;
   import data.friendData.FriendRoleData;
   import flash.display.*;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.text.TextField;
   import ui.options.OptionsControl;
   import wx.component.*;
   import wx.layout.*;
   
   public final class BubbleOutput extends Sprite
   {
      
      public static const LEFT:int = -1;
      
      public static const RIGHT:int = 1;
      
      public static const HEIGHT:int = 160;
      
      private var m_container:Panel;
      
      private var m_msgItem:FriendMsgItem;
      
      private var m_rightArr:Array;
      
      private var m_position:int = 0;
      
      private var m_friendInfo:TextField;
      
      private var m_label_front:Label;
      
      private var m_label_back:Label;
      
      private var type:int;
      
      private var friendRoleData:FriendRoleData;
      
      private var m_showOption:Boolean;
      
      public function BubbleOutput()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         var _loc2_:DisplayObject = null;
         _loc2_ = GlobalResource.getDisplayObject(GlobalResource.TEXTAREA2);
         if(_loc2_)
         {
            _loc2_.width = 238;
            _loc2_.height = 160 + 20 + 6;
            _loc2_.y = -2;
            _loc2_.x = -3;
            addChild(_loc2_);
         }
         var _loc1_:VerticalLayout = new VerticalLayout();
         _loc1_.verticalGap = 3;
         this.m_container = new Panel();
         this.m_container.layout = _loc1_;
         this.m_container.move(0,20);
         this.m_container.setActualSize(232,160 + 3);
         addChild(this.m_container);
         this.m_rightArr = [];
         this.m_friendInfo = new TextField();
         this.m_friendInfo.text = "";
         this.m_friendInfo.width = 0;
         this.m_friendInfo.height = 0;
         this.m_friendInfo.x = 40;
         this.m_friendInfo.y = -2;
         this.addChild(this.m_friendInfo);
         this.type = 10;
         this.m_showOption = false;
         this.addEventListener("mouseWheel",this.onMouseWheel);
      }
      
      private function onMouseWheel(param1:MouseEvent) : void
      {
         this.m_container.onMouseWheel(param1);
      }
      
      public function pushBubbleInfo(param1:DataChatMsg, param2:int = -1) : void
      {
         var _loc3_:FriendMsgItem = null;
         while(this.m_container.numElements > 50 - 1)
         {
            _loc3_ = this.m_container.removeElementAt(0) as FriendMsgItem;
            if(_loc3_.align == 1)
            {
               this.m_rightArr.shift();
            }
         }
         this.m_msgItem = FriendRenderControl.getInstance().friendMsgItem(friendRoleData.name,this.m_position);
         if(this.m_msgItem == null)
         {
            return;
         }
         this.m_msgItem.updataMsgItem(param1);
         this.m_msgItem.align = param2;
         FriendRenderControl.getInstance().setDelay(this.m_container.y);
         this.m_container.addElement(this.m_msgItem);
         this.m_container.invalidateList();
         if(param2 == 1)
         {
            this.m_rightArr.push(this.m_msgItem);
         }
         this.resetPosition();
         this.m_position++;
         if(this.m_position >= 50)
         {
            this.m_position = 0;
         }
         this.setScrollMaxValue();
         trace("增加聊天信息，",m_friendInfo.name," this.m_container.numElements:",this.m_container.numElements);
      }
      
      private function resetPosition() : void
      {
         var _loc1_:FriendMsgItem = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.m_rightArr.length)
         {
            _loc1_ = this.m_rightArr[_loc2_] as FriendMsgItem;
            _loc1_.x = this.m_container.width - 33 - _loc1_.m_text.textWidth - 15;
            _loc2_++;
         }
      }
      
      private function setScrollMaxValue() : void
      {
         var _loc3_:FriendMsgItem = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this.m_container.numElements)
         {
            _loc3_ = this.m_container.getElementAt(_loc2_) as FriendMsgItem;
            _loc1_ += _loc3_.height;
            _loc2_++;
         }
         this.m_container.scrollV = this.m_container.maxScrollV;
      }
      
      public function destory() : void
      {
         if(this.m_container)
         {
            this.m_container.removeAllElements();
         }
         this.m_msgItem = null;
         FriendRenderControl.getInstance().closetfList(this.friendRoleData.name);
      }
      
      public function setFriendRoleData(param1:FriendRoleData) : void
      {
         this.friendRoleData = param1;
         this.m_friendInfo.htmlText = "<font color=\'#FFFFFF\'>你正在与</font><font color=\'#FFFF00\'><a href=\'event:clickName\'><u>" + this.friendRoleData.name + "</u></a></font><font color=\'#FFFFFF\'>聊天</font>";
         this.m_friendInfo.width = this.m_friendInfo.textWidth + 5;
         this.m_friendInfo.height = this.m_friendInfo.textHeight + 4;
         this.m_friendInfo.selectable = false;
         this.m_friendInfo.x = (218 - this.m_friendInfo.width) / 2;
         this.m_friendInfo.addEventListener("link",this.showOptionOn);
         this.m_friendInfo.addEventListener("click",this.onClickFriendName);
      }
      
      public function setBarracksData() : void
      {
         this.m_friendInfo.htmlText = "<font color=\'#FFFFFF\'>你正在神军营群聊</font>";
         this.m_friendInfo.width = this.m_friendInfo.textWidth + 5;
         this.m_friendInfo.height = this.m_friendInfo.textHeight + 4;
         this.m_friendInfo.selectable = false;
         this.m_friendInfo.x = (218 - this.m_friendInfo.width) / 2;
      }
      
      public function setFriendRoleDataSex(param1:int) : void
      {
         this.friendRoleData.sex = param1;
      }
      
      private function showOptionOn(param1:TextEvent) : void
      {
         this.m_showOption = true;
      }
      
      private function onClickFriendName(param1:MouseEvent) : void
      {
         var _loc2_:RoleData = null;
         param1.stopPropagation();
         if(this.m_showOption)
         {
            _loc2_ = new RoleData();
            _loc2_.name = this.friendRoleData.name;
            _loc2_.classID = this.friendRoleData.classID;
            _loc2_.level = this.friendRoleData.level;
            _loc2_.id = this.friendRoleData.id;
            _loc2_.rid = this.friendRoleData.rid;
            _loc2_.sex = this.friendRoleData.sex;
            OptionsControl.getInstance().showList(this.type,_loc2_);
         }
         this.m_showOption = false;
      }
   }
}

