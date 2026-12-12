package func.roomInvite
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import wx.events.ItemClickEvent;
   
   public class RoomInvitePanel extends F_window
   {
      
      private static const PLAYER_COUNT:int = 6;
      
      private var m_mcPlayerVec:Vector.<OneRoomPlayerItem>;
      
      private var m_mcContainer:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_btnPageUp:F_button;
      
      private var m_btnPageDown:F_button;
      
      private var m_textPage:F_label;
      
      private var m_currentPage:int;
      
      public function RoomInvitePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = false;
         m_barType = 2;
         m_resourceList = ["RoomInvitePanel"];
      }
      
      override public function show() : void
      {
         this.x = 400;
         this.y = 50;
         this.m_currentPage = 1;
         if(this.m_tabBar)
         {
            this.m_tabBar.setSelectIndexWithoutDispatchEvent(1);
         }
         super.show();
         this.refresh();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_RoomInvitePanel_Mc") as MovieClip;
         initName();
         super.createChildren();
         m_currentPage = 1;
         this.refresh();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mcPlayerVec = new Vector.<OneRoomPlayerItem>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_mcPlayerVec.push(new OneRoomPlayerItem(m_mainView["fla_mcPlayer" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnFriend"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnAll"] as SimpleButton);
         m_tabBar.selectIndex = 1;
         m_btnPageUp = new F_button(m_mainView["fla_btnPageUp"] as SimpleButton);
         m_btnPageDown = new F_button(m_mainView["fla_btnPageDown"] as SimpleButton);
         m_textPage = new F_label(m_mainView["fla_textPage"] as TextField);
         m_btnPageDown.addEventListener("click",onPageDown);
         m_btnPageUp.addEventListener("click",onPageUp);
         m_tabBar.addEventListener("itemClick",onItemClick);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         RoomInviteControl.getInstance().switchTab();
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         var _loc2_:int = m_currentPage - 1;
         if(_loc2_ < 1)
         {
            _loc2_ = 1;
         }
         if(_loc2_ != m_currentPage)
         {
            m_currentPage = _loc2_;
            this.refresh();
         }
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         var _loc2_:int = m_currentPage + 1;
         var _loc3_:Vector.<RoomInviteOnePlayer> = getShowVec();
         var _loc4_:int = 1;
         if(_loc3_)
         {
            _loc4_ = (_loc3_.length + 6 - 1) / 6;
            if(_loc4_ > 9)
            {
               _loc4_ = 9;
            }
            else if(_loc4_ < 1)
            {
               _loc4_ = 1;
            }
         }
         if(_loc2_ > _loc4_)
         {
            _loc2_ = _loc4_;
         }
         if(_loc2_ != m_currentPage)
         {
            m_currentPage = _loc2_;
            this.refresh();
         }
      }
      
      public function setCurrentPage(param1:int) : void
      {
         if(this.m_currentPage != param1)
         {
            this.m_currentPage = param1;
            this.refresh();
         }
      }
      
      public function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!this.m_loadCompleted)
         {
            return;
         }
         if(!this.isPopUp)
         {
            return;
         }
         var _loc3_:Vector.<RoomInviteOnePlayer> = getShowVec();
         if(!_loc3_)
         {
            _loc4_ = 0;
            while(_loc4_ < 6)
            {
               this.m_mcPlayerVec[_loc4_].resetPlayerData(null);
               _loc4_++;
            }
            this.m_textPage.text = "1/1";
            return;
         }
         var _loc5_:int = 1;
         if(_loc3_)
         {
            _loc5_ = (_loc3_.length + 6 - 1) / 6;
            if(_loc5_ > 9)
            {
               _loc5_ = 9;
            }
            else if(_loc5_ < 1)
            {
               _loc5_ = 1;
            }
         }
         if(m_currentPage > _loc5_)
         {
            m_currentPage = _loc5_;
         }
         if(m_currentPage < 1)
         {
            m_currentPage = 1;
         }
         _loc4_ = 0;
         while(_loc4_ < 6)
         {
            _loc1_ = (m_currentPage - 1) * 6 + _loc4_;
            if(_loc1_ < _loc3_.length)
            {
               _loc2_ = (_loc1_ + RoomInviteControl.getInstance().startIndex) % _loc3_.length;
               this.m_mcPlayerVec[_loc4_].resetPlayerData(_loc3_[_loc2_],this.m_tabBar.selectIndex);
            }
            else
            {
               this.m_mcPlayerVec[_loc4_].resetPlayerData(null);
            }
            _loc4_++;
         }
         this.m_textPage.text = m_currentPage + "/" + _loc5_;
      }
      
      public function getShowVec() : Vector.<RoomInviteOnePlayer>
      {
         switch(int(this.m_tabBar.selectIndex) - 1)
         {
            case 0:
               return RoomInviteControl.getInstance().selectedFriendVec;
            case 1:
               return RoomInviteControl.getInstance().selectedPlayerVec;
            default:
               return null;
         }
      }
   }
}

