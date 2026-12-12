package ui.fieldGuide
{
   import flash.display.MovieClip;
   import uiComponent.button.F_tabBar;
   import wx.core.UIComponent;
   import wx.events.ItemClickEvent;
   
   public class SoulListPanel extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_btnsTab:F_tabBar;
      
      public function SoulListPanel(param1:MovieClip)
      {
         super();
         this.m_view = param1;
         this.initPanel();
      }
      
      private function initPanel() : void
      {
         this.m_btnsTab = new F_tabBar();
         this.m_btnsTab.pushSimpleBtn(this.m_view["fla_btnQuanWuHun"]);
         this.m_btnsTab.pushSimpleBtn(this.m_view["fla_btnYouJia"]);
         this.m_btnsTab.pushSimpleBtn(this.m_view["fla_btn100Ji"]);
         this.m_btnsTab.pushSimpleBtn(this.m_view["fla_btnSPingDing"]);
         this.initListener();
      }
      
      private function initListener() : void
      {
         this.m_btnsTab.addEventListener(ItemClickEvent.ITEM_CLICK,this.onItemClick);
         this.m_btnsTab.selectIndex = 1;
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         switch(this.m_btnsTab.selectIndex)
         {
            case 1:
            case 2:
            case 3:
            case 4:
         }
      }
      
      public function openOrClosePanel(param1:Boolean) : void
      {
         this.m_view.visible = param1;
      }
   }
}

