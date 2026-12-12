package ui.base
{
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.login.base.UserNameRenderer;
   import uiComponent.button.F_button;
   import uiComponent.group.F_dropDownPanel;
   import uiComponent.text.F_limitCharsInput;
   import wx.collections.ArrayCollection;
   import wx.events.ItemClickEvent;
   
   public class DropLimitInput extends F_limitCharsInput
   {
      
      private var m_panel:MovieClip;
      
      private var m_dropDown:F_dropDownPanel;
      
      private var m_foldBtn:F_button;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_dataProviderChanged:Boolean = false;
      
      private var m_selectedIndex:int;
      
      public function DropLimitInput(param1:MovieClip)
      {
         m_panel = param1;
         super(m_panel["fla_textUserName"]);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_foldBtn = new F_button(m_panel["fla_btnDropArrow"]);
         m_foldBtn.addEventListener("click",this.foldBtnOnClick);
         m_foldBtn.visible = false;
         m_dropDown = new F_dropDownPanel(m_panel["fla_mcDropPanel"]);
         m_dropDown.visible = false;
         m_dropDown.itemRenderer = new UserNameRenderer();
         m_dropDown.dataGroup.addEventListener("clear",onClearName);
         m_dropDown.dataGroup.addEventListener("mouseDown",this.dropDown_clickHandler);
         m_dropDown.addEventListener("itemClick",this.dropDown_itemClickHandler);
         m_dropDown.addEventListener("change",this.dropDown_changeHandler);
      }
      
      private function app_mouseDownHandler(param1:MouseEvent) : void
      {
         if(m_dropDown.isPopUp)
         {
            m_stage.removeEventListener("mouseDown",this.app_mouseDownHandler);
            m_dropDown.visible = false;
         }
      }
      
      private function onClearName(param1:LocalEvent) : void
      {
         dispatchEvent(new LocalEvent("clear",param1.Parameter));
      }
      
      private function foldBtnOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = null;
         if(m_dropDown.isPopUp)
         {
            app_mouseDownHandler(null);
            return;
         }
         m_stage.addEventListener("mouseDown",this.app_mouseDownHandler);
         m_dropDown.visible = true;
         param1.stopPropagation();
      }
      
      private function dropDown_clickHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function dropDown_itemClickHandler(param1:ItemClickEvent) : void
      {
         if(m_dropDown.isPopUp)
         {
            text = m_dropDown.selectedLabel;
            app_mouseDownHandler(null);
            dispatchEvent(new Event("change"));
         }
      }
      
      private function dropDown_changeHandler(param1:Event) : void
      {
         text = this.m_dropDown.selectedLabel;
      }
      
      public function get dataProvider() : ArrayCollection
      {
         return this.m_dropDown.dataProvider;
      }
      
      public function set dataProvider(param1:ArrayCollection) : void
      {
         if(param1)
         {
            m_dataProvider = param1;
            if(m_dataProvider.length == 0)
            {
               m_foldBtn.visible = false;
            }
            else
            {
               m_foldBtn.visible = true;
            }
         }
         else
         {
            m_dataProvider = param1;
            m_foldBtn.visible = false;
         }
         m_dataProviderChanged = true;
         m_dropDown.dataProvider = m_dataProvider;
      }
      
      public function get selectedItem() : Object
      {
         return this.m_dropDown.selectedItem;
      }
      
      public function get selectedIndex() : int
      {
         return this.m_dropDown.selectedIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         this.m_dropDown.selectedIndex = param1;
      }
   }
}

