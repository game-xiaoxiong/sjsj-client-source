package ui.roleFind.lists
{
   import cfg.GlobalResource;
   import data.friendData.FriendRoleData;
   import flash.display.DisplayObject;
   import ui.base.DataGridTitle;
   import wx.collections.ArrayCollection;
   import wx.component.DataGroup;
   import wx.core.UIComponent;
   import wx.events.ItemClickEvent;
   import wx.layout.VerticalLayout;
   
   public class RoleList extends UIComponent
   {
      
      private var m_dataGroup:DataGroup;
      
      private var m_dataChanged:Boolean = false;
      
      public var m_currentSelect:RoleFindItemrenderer;
      
      private var m_gid:int;
      
      private var m_title:DataGridTitle;
      
      private var m_data:FriendRoleData;
      
      public function RoleList()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.init();
      }
      
      private function init() : void
      {
         var _loc1_:DisplayObject = GlobalResource.getDisplayObject(GlobalResource.TEXTAREA);
         _loc1_.width = 190;
         _loc1_.height = 50;
         addChild(_loc1_);
         this.m_dataGroup = new DataGroup();
         this.m_dataGroup.layout = new VerticalLayout();
         this.m_dataGroup.itemRenderer = new RoleFindItemrenderer();
         addChild(this.m_dataGroup);
         this.m_dataGroup.addEventListener("itemClick",this.onItemClickHandler);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         this.m_dataGroup.setActualSize(190,52);
         this.m_dataGroup.move(0,0);
      }
      
      override protected function commitProperties() : void
      {
         super.commitProperties();
         if(this.m_dataChanged)
         {
            this.m_dataChanged = false;
            this.m_dataGroup.dataProvider = this.getList([this.m_data]);
         }
      }
      
      public function get data() : FriendRoleData
      {
         return this.m_data;
      }
      
      public function set data(param1:FriendRoleData) : void
      {
         if(this.m_data == param1)
         {
            return;
         }
         if(!param1)
         {
            this.m_dataGroup.removeAllElements();
            this.m_data = null;
            this.m_gid = 0;
         }
         else
         {
            this.m_data = param1;
            this.m_gid = this.m_data.id;
         }
         this.m_dataChanged = true;
         invalidateProperties();
      }
      
      private function onItemClickHandler(param1:ItemClickEvent) : void
      {
         var _loc2_:FriendRoleData = param1.item as FriendRoleData;
         this.m_gid = _loc2_.id;
      }
      
      private function getList(param1:Array) : ArrayCollection
      {
         return new ArrayCollection(param1);
      }
      
      public function get gid() : int
      {
         return this.m_gid;
      }
      
      override public function destroy() : void
      {
         this.m_dataGroup.removeAllElements();
      }
   }
}

