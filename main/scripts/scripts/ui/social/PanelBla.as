package ui.social
{
   import cfg.Global;
   import data.GameData;
   import data.friendData.FriendRoleData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import ui.checkBox.F_checkBoxGroup;
   import ui.masterApprentice.MasterApprenticeSend;
   import ui.social.lists.BlaList;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.HashMap;
   
   public class PanelBla extends F_window
   {
      
      public static const FILTER_GREY_COLOR:Array = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
      
      private var m_frame:MovieClip;
      
      private var m_text:F_label;
      
      private var m_select:Boolean;
      
      private var m_currPoint:int;
      
      private var m_evaluate:Array;
      
      private var m_item0:BlaList;
      
      private var m_item1:BlaList;
      
      private var m_item2:BlaList;
      
      private var m_item3:BlaList;
      
      private var m_item4:BlaList;
      
      private var m_item5:BlaList;
      
      private var m_item6:BlaList;
      
      private var m_nex:F_button;
      
      private var m_pre:F_button;
      
      private var m_chats:Array;
      
      private var m_icons:Array;
      
      private var m_vips:Array;
      
      private var m_nams:Array;
      
      private var m_lins:Array;
      
      private var m_close:F_button;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_bla_list:HashMap;
      
      private var m_items:Array;
      
      private var m_len:int;
      
      private var m_beg:int;
      
      private var m_cur:int;
      
      private var m_end:int;
      
      private var m_total:int;
      
      private var m_key:Array;
      
      private var m_arr:Array;
      
      private var m_list_len:int = 6;
      
      private var m_name:F_label;
      
      private var m_dmList:Array = [];
      
      public function PanelBla()
      {
         super();
         this.moveable = false;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_BlackPanel") as MovieClip;
         }
         m_mainView.x = 116;
         m_mainView.y = 65;
         m_item0 = new BlaList(m_mainView["fla_mcItem0"]);
         m_item1 = new BlaList(m_mainView["fla_mcItem1"]);
         m_item2 = new BlaList(m_mainView["fla_mcItem2"]);
         m_item3 = new BlaList(m_mainView["fla_mcItem3"]);
         m_item4 = new BlaList(m_mainView["fla_mcItem4"]);
         m_item5 = new BlaList(m_mainView["fla_mcItem5"]);
         m_nex = new F_button(m_mainView["fla_btnNex"]);
         m_pre = new F_button(m_mainView["fla_btnPre"]);
         m_text = new F_label(m_mainView["fla_textNum"]);
         m_close = new F_button(m_mainView["fla_btnClose"]);
         m_name = new F_label(m_mainView["fla_textName"]);
         m_name.visible = false;
         m_items = [];
         m_items.push(m_item0,m_item1,m_item2,m_item3,m_item4,m_item5);
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_items[_loc1_].visible = false;
            m_items[_loc1_].setMode(1);
            _loc1_++;
         }
         m_checkboxGroup = new F_checkBoxGroup();
         _loc2_ = 1;
         while(_loc2_ <= 2)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mainView["fla_checkBox" + _loc2_] as MovieClip);
            _loc2_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         m_checkboxGroup.selectItem(1);
         m_selectBoxIndex = 1;
         m_bla_list = GameData.g_blackList;
         m_len = m_bla_list.size();
         m_key = m_bla_list.keys();
         m_beg = 0;
         m_cur = 1;
         m_end = m_len > m_list_len ? m_list_len : m_len;
         openInit();
         m_text.text = m_cur.toString() + "/" + Math.ceil(m_len / 6);
         m_name.text = "黑名单 （0/30）";
         addElement(m_mainView);
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(m_selectBoxIndex == _loc2_)
         {
            m_checkboxGroup.selectItem(m_selectBoxIndex);
            return;
         }
         m_selectBoxIndex = _loc2_;
         if(_loc2_ == 2)
         {
            MasterApprenticeSend.sendGetDMsclosedMenu();
            refreshDMList();
         }
         else if(_loc2_ == 1)
         {
            resetList();
         }
      }
      
      public function updateDMsclosedMenu(param1:Array) : void
      {
         var _loc2_:FriendRoleData = null;
         m_dmList = [];
         for each(var _loc3_:Array in param1)
         {
            _loc2_ = new FriendRoleData();
            _loc2_.id = int(_loc3_[0]);
            _loc2_.name = String(_loc3_[1]);
            _loc2_.sex = int(_loc3_[2]);
            m_dmList.push(_loc2_);
         }
         if(m_selectBoxIndex == 2)
         {
            refreshDMList();
         }
      }
      
      private function refreshDMList() : void
      {
         m_key = m_dmList;
         m_arr = m_dmList;
         m_len = m_arr.length;
         m_beg = 0;
         m_cur = m_len > 0 ? 1 : 0;
         m_end = m_len > m_list_len ? m_list_len : m_len;
         for each(var _loc1_:BlaList in m_items)
         {
            _loc1_.setMode(2);
         }
         updateDMItems();
      }
      
      private function updateDMItems() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_items.length)
         {
            m_items[_loc1_].updateData(_loc1_ + m_beg < m_end ? m_arr[_loc1_ + m_beg] as FriendRoleData : null);
            _loc1_++;
         }
         pageSize();
      }
      
      private function onPreHandler(param1:MouseEvent) : void
      {
         if(m_beg - 6 >= 0)
         {
            m_beg -= 6;
            m_end = m_beg + 6;
         }
         updateItems();
      }
      
      private function onNexHandler(param1:MouseEvent) : void
      {
         if(m_beg + 6 < m_key.length)
         {
            m_beg += 6;
            if(m_end + 6 < m_key.length)
            {
               m_end += 6;
            }
            else
            {
               m_end = m_key.length;
            }
         }
         updateItems();
      }
      
      private function updateItems() : void
      {
         var _loc3_:int = 0;
         if(!m_key)
         {
            return;
         }
         if(m_selectBoxIndex == 2)
         {
            updateDMItems();
            return;
         }
         sortOnline();
         var _loc1_:Array = packItem();
         var _loc2_:int = int(m_items.length > _loc1_.length ? _loc1_.length : m_items.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            m_items[_loc3_].update(_loc1_[_loc3_]);
            _loc3_++;
         }
         _loc3_ = _loc2_;
         while(_loc3_ < m_items.length)
         {
            m_items[_loc3_].visible = false;
            _loc3_++;
         }
         pageSize();
      }
      
      private function packItem() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = m_beg;
         while(_loc2_ < m_end)
         {
            _loc1_.push(m_arr[_loc2_].name);
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function sortOnline() : void
      {
         var _loc4_:int = 0;
         var _loc1_:FriendRoleData = null;
         var _loc3_:Array = [];
         var _loc2_:Array = [];
         m_arr = m_bla_list.values();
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
         _loc3_.sortOn(["VIPWeight","id"],[0x10 | 2,0x10 | 2]);
         _loc2_.sortOn("id",0x10 | 2);
         this.m_arr = _loc3_;
         for each(_loc1_ in _loc2_)
         {
            this.m_arr[m_arr.length] = _loc1_;
         }
      }
      
      public function pageSize() : void
      {
         if(!m_key)
         {
            m_total = 1;
            m_text.text = "0/0";
            return;
         }
         m_total = Math.ceil(m_key.length / 6);
         if(m_total == 0)
         {
            m_text.text = "0/0";
         }
         else
         {
            m_text.text = (int(m_beg / 6 + 1)).toString() + "/" + m_total.toString();
         }
      }
      
      public function openInit() : void
      {
         initListerner();
         if(m_selectBoxIndex == 2)
         {
            MasterApprenticeSend.sendGetDMsclosedMenu();
            refreshDMList();
         }
         else
         {
            resetList();
         }
      }
      
      private function initListerner() : void
      {
         m_nex.addDisObjectEventListener("click",onNexHandler);
         m_pre.addDisObjectEventListener("click",onPreHandler);
         Global.g_LocalEvents.addEventListener("black_list_update",this.updateList,false,0,true);
      }
      
      private function updateList(param1:Event) : void
      {
         var _loc2_:String = param1.type;
         if("black_list_update" === _loc2_)
         {
            if(this.m_bla_list)
            {
               resetList();
            }
         }
      }
      
      private function resetList() : void
      {
         this.m_bla_list = GameData.g_blackList;
         for each(var _loc1_:BlaList in m_items)
         {
            _loc1_.setMode(1);
         }
         m_len = m_bla_list.size();
         m_key = m_bla_list.keys();
         m_text.text = m_cur.toString() + "/" + Math.ceil(m_len / 6);
         m_beg = 0;
         m_cur = m_len > 0 ? 1 : 0;
         m_end = m_len > m_list_len ? m_list_len : m_len;
         m_text.text = m_cur.toString() + "/" + Math.ceil(m_len / 6);
         updateItems();
         m_name.text = "黑名单 （" + m_len + "/30）";
      }
      
      private function removeListerner() : void
      {
         m_nex.removeDisObjectEventListener("click",onNexHandler);
         m_pre.removeDisObjectEventListener("click",onPreHandler);
         Global.g_LocalEvents.removeEventListener("black_list_update",this.updateList);
      }
      
      override protected function createChildren() : void
      {
         if(!m_mainView)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_BlackPanel") as MovieClip;
         }
         super.createChildren();
      }
      
      override protected function measure() : void
      {
         if(!m_mainView)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_BlackPanel") as MovieClip;
         }
         super.measure();
         measuredHeight = m_mainView.height;
         measuredWidth = m_mainView.width;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListerner();
      }
   }
}

