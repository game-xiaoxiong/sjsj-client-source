package ui.social
{
   import control.ui.ChatMessageControl;
   import data.GameData;
   import data.friendData.FriendRoleData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.text.TextField;
   import ui.commonComponent.CommonSearchText;
   import ui.prompt.PromptControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.HashMap;
   
   public class FriendItemList extends F_displayPlugin
   {
      
      public static const FILTER_GREY_COLOR:Array = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
      
      private var m_frame:MovieClip;
      
      private var m_text:F_label;
      
      private var m_nex:F_button;
      
      private var m_pre:F_button;
      
      private var m_fri_list:HashMap;
      
      private var m_items:Array;
      
      private var m_len:int;
      
      private var m_beg:int;
      
      private var m_cur:int;
      
      private var m_end:int;
      
      private var m_total:int;
      
      private var m_key:Array;
      
      private var m_arr:Array;
      
      private var m_list_len:int = 5;
      
      private var m_type:int;
      
      private var m_btnSearch:F_button;
      
      private var m_searchStr:String = "";
      
      private var m_txtSearch:TextField;
      
      public function FriendItemList(param1:MovieClip)
      {
         super(param1);
         m_frame = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_btnSearch = new F_button(m_frame["fla_btnSearch"]);
         m_nex = new F_button(m_frame["fla_btnNex"]);
         m_pre = new F_button(m_frame["fla_btnPre"]);
         m_text = new F_label(m_frame["fla_textNum"]);
         m_items = [];
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_items.push(new FriendItem(m_frame["fla_mcItem" + _loc1_]));
            _loc1_++;
         }
         addSearchText();
         this.resetList();
      }
      
      private function addSearchText() : void
      {
         m_txtSearch = new TextField();
         m_txtSearch.type = "input";
         m_txtSearch.width = 120;
         m_txtSearch.height = 26;
         m_txtSearch.x = 367;
         m_txtSearch.y = -28;
         m_txtSearch.autoSize = "none";
         m_txtSearch.maxChars = 8;
         m_frame.addChild(m_txtSearch);
         var _loc1_:CommonSearchText = new CommonSearchText(m_txtSearch,"请输入玩家名字");
         _loc1_.strDefault = "请输入玩家名字";
         _loc1_.updateCallback = updateFriSearch;
      }
      
      public function updateFriSearch(param1:String = "") : void
      {
         if(param1 != "")
         {
            m_searchStr = param1;
         }
         else if(m_txtSearch && m_txtSearch.text != "")
         {
            m_txtSearch.text = "请输入玩家名字";
         }
      }
      
      private function updateList(param1:String = "") : void
      {
         var _loc6_:int = 0;
         var _loc3_:String = null;
         var _loc4_:FriendRoleData = null;
         var _loc2_:HashMap = GameData.g_friendList;
         var _loc5_:Array = _loc2_.keys();
         var _loc7_:HashMap = new HashMap();
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc3_ = _loc5_[_loc6_];
            if(_loc3_.indexOf(param1) != -1)
            {
               _loc4_ = GameData.g_friendList.getValue(_loc3_);
               _loc7_.put(_loc3_,GameData.g_friendList.getValue(_loc3_));
            }
            _loc6_++;
         }
         this.m_fri_list = _loc7_;
         sortOnline();
         m_len = m_fri_list.size();
         m_key = m_fri_list.keys();
         m_cur = m_len > 0 ? 1 : 0;
         setCurrent();
         updateItems();
      }
      
      private function onPreHandler(param1:MouseEvent) : void
      {
         if(m_beg - m_list_len >= 0)
         {
            m_beg -= m_list_len;
            m_end = m_beg + m_list_len;
         }
         updateItems();
      }
      
      private function onNexHandler(param1:MouseEvent) : void
      {
         if(m_beg + m_list_len < m_key.length)
         {
            m_beg += m_list_len;
            if(m_end + m_list_len < m_key.length)
            {
               m_end += m_list_len;
            }
            else
            {
               m_end = m_key.length;
            }
         }
         updateItems();
      }
      
      public function resetValue() : void
      {
         m_beg = 0;
         m_end = 0;
      }
      
      public function resetList() : void
      {
         this.m_searchStr = "";
         m_txtSearch.text = "请输入玩家名字";
         if(m_type == 0)
         {
            this.m_fri_list = GameData.g_friendList;
         }
         else if(m_type == 1)
         {
            this.m_fri_list = GameData.g_recentList;
         }
         else
         {
            this.m_fri_list = GameData.g_newList;
         }
         sortOnline();
         m_len = m_fri_list.size();
         m_key = m_fri_list.keys();
         m_cur = m_len > 0 ? 1 : 0;
         setCurrent();
         updateItems();
      }
      
      private function setCurrent() : void
      {
         if(m_beg + 1 > m_len)
         {
            m_beg = 0;
         }
         if(m_end == 0)
         {
            m_end = m_len > m_list_len ? m_list_len : m_len;
         }
         else
         {
            m_end = m_len > (int(m_beg / m_list_len + 1)) * m_list_len ? m_end : m_len;
         }
      }
      
      private function sortOnline() : void
      {
         var _loc4_:int = 0;
         var _loc1_:FriendRoleData = null;
         var _loc3_:Array = [];
         var _loc2_:Array = [];
         m_arr = m_fri_list.values();
         for each(_loc1_ in this.m_arr)
         {
            if(_loc1_.online == 1)
            {
               _loc3_.push(_loc1_);
            }
            else
            {
               _loc2_.push(_loc1_);
            }
         }
         _loc3_.sortOn(["intimacy","VIPWeight","id"],[0x10 | 2,0x10 | 2,0x10 | 2]);
         _loc2_.sortOn(["intimacy","id"],[0x10 | 2,0x10 | 2]);
         this.m_arr = _loc3_;
         for each(_loc1_ in _loc2_)
         {
            this.m_arr[m_arr.length] = _loc1_;
         }
      }
      
      public function updateStat() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_arr.length)
         {
            if(ChatMessageControl.getInstance().getMessageMinimizeIcon(m_arr[_loc1_].name))
            {
               m_arr[_loc1_].rid = 1;
            }
            else
            {
               m_arr[_loc1_].rid = 0;
            }
            _loc1_++;
         }
      }
      
      public function updateChat() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_items.length)
         {
            _loc1_++;
         }
      }
      
      private function updateItems() : void
      {
         var _loc1_:FriendRoleData = null;
         var _loc2_:int = 0;
         var _loc4_:String = null;
         if(!m_key)
         {
            return;
         }
         var _loc3_:Array = packItem();
         _loc2_ = 0;
         while(_loc2_ < m_items.length)
         {
            _loc4_ = _loc3_[_loc2_];
            if(_loc4_)
            {
               _loc1_ = m_fri_list.getValue(_loc4_);
            }
            else
            {
               _loc1_ = null;
            }
            m_items[_loc2_].update(m_type,_loc1_);
            _loc2_++;
         }
         pageSize();
      }
      
      private function packItem() : Array
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc1_:Array = [];
         _loc2_ = m_beg;
         while(_loc2_ < m_end)
         {
            _loc3_ = [];
            if(m_arr[_loc2_])
            {
               _loc3_.push(m_arr[_loc2_].name);
               _loc1_.push(_loc3_);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function pageSize() : void
      {
         if(!m_key)
         {
            m_total = 1;
            m_text.text = "0/0";
            return;
         }
         m_total = Math.ceil(m_key.length / m_list_len);
         if(m_total == 0)
         {
            m_text.text = "0/0";
         }
         else
         {
            m_text.text = (int(m_beg / m_list_len + 1)).toString() + "/" + m_total.toString();
         }
      }
      
      public function setType(param1:int) : void
      {
         m_type = param1;
         resetList();
      }
      
      public function initListerner() : void
      {
         m_nex.addDisObjectEventListener("click",onNexHandler);
         m_pre.addDisObjectEventListener("click",onPreHandler);
         m_btnSearch.addDisObjectEventListener("click",onSearchHandler);
      }
      
      public function removeListener() : void
      {
         m_nex.removeDisObjectEventListener("click",onNexHandler);
         m_pre.removeDisObjectEventListener("click",onPreHandler);
         m_btnSearch.removeDisObjectEventListener("click",onSearchHandler);
      }
      
      private function onSearchHandler(param1:MouseEvent) : void
      {
         if(this.m_searchStr == "")
         {
            PromptControl.getInstance().autoDestroyText("请输入玩家名字");
            return;
         }
         m_cur = 1;
         this.updateList(this.m_searchStr);
      }
   }
}

