package func.destinyTrial
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import net.protocol.destinyTrial.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.scrollBar.F_scrollBar;
   import uiComponent.text.F_label;
   import wx.collections.ArrayCollection;
   import wx.component.DataGroup;
   import wx.component.ItemRenderer;
   import wx.core.IFactory;
   import wx.events.ItemClickEvent;
   import wx.events.ScrollEvent;
   import wx.layout.VerticalLayout;
   
   public class SocialListPanel extends F_displayPlugin
   {
      
      private var m_panel:MovieClip;
      
      private var m_containBox:MovieClip;
      
      private var m_dataGroup:DataGroup;
      
      private var m_selectedItem:ItemRenderer;
      
      private var m_selectedIndex:int;
      
      private var m_selectedLabel:String;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_isDataChanged:Boolean;
      
      private var m_scrollBar:F_scrollBar;
      
      private var m_scroll:MovieClip;
      
      private var m_txtProgress:F_label;
      
      private var m_btnGetExp:SimpleButton;
      
      private var m_progressBar:MovieClip;
      
      private var m_mcExpGet:MovieClip;
      
      private var m_content:MovieClip;
      
      public function SocialListPanel(param1:MovieClip, param2:MovieClip, param3:MovieClip)
      {
         super(param1);
         m_panel = param1;
         m_scroll = param2;
         m_content = param3;
         m_scrollBar = new F_scrollBar(this.m_scroll,"vertical",Global.g_Stage);
         m_scrollBar.addEventListener("scroll",onScrollHandler);
         m_scrollBar.maximum = 0 + m_panel.height;
         m_scrollBar.minimum = 0;
         iniUI();
      }
      
      protected function iniUI() : void
      {
         m_containBox = m_panel;
         m_containBox.scrollRect = new Rectangle(0,0,m_containBox.width,m_containBox.height);
         m_dataGroup = new DataGroup();
         m_dataGroup.layout = new VerticalLayout();
         m_dataGroup.addEventListener("itemClick",dg_itemClickHandler);
         m_containBox.addChild(m_dataGroup);
         m_txtProgress = new F_label(m_content["fla_txtProgress"]);
         m_btnGetExp = m_content["fla_btnGet"] as SimpleButton;
         m_mcExpGet = m_content["fla_mcExpGet"];
         m_progressBar = m_content["fla_expBar"];
         m_progressBar.gotoAndStop(0);
         m_btnGetExp.addEventListener("click",getExpClickHandler);
      }
      
      private function getExpClickHandler(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(DestinyTrialControl.getInstance().socialExpGet)
         {
            PromptControl.getInstance().autoDestroyText("今日已领取");
            return;
         }
         if(DestinyTrialControl.getInstance().socicalExp == 0)
         {
            PromptControl.getInstance().autoDestroyText("当前没有助力经验可领取");
            return;
         }
         if(DestinyTrialControl.getInstance().socicalExp < 250)
         {
            _loc3_ = "当前助力经验未满，是否确认领取？（请注意每日仅可领取一次）";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
            _loc2_.yesLabel = "确定";
            _loc2_.noLabel = "取消";
            _loc2_.yesCallBack = doGetSocialExp;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            doGetSocialExp();
         }
      }
      
      private function doGetSocialExp() : void
      {
         Send.sendDestinyTrialSocialGetExp();
      }
      
      public function refreshData() : void
      {
         var _loc1_:int = DestinyTrialControl.getInstance().socicalExp;
         m_txtProgress.text = _loc1_ + "/" + 250;
         m_progressBar.gotoAndStop(_loc1_ / 250 * 100);
         this.m_btnGetExp.visible = !DestinyTrialControl.getInstance().socialExpGet;
         m_mcExpGet.visible = DestinyTrialControl.getInstance().socialExpGet;
      }
      
      protected function update() : void
      {
         if(m_isDataChanged)
         {
            m_dataGroup.dataProvider = m_dataProvider;
         }
         m_dataGroup.setActualSize(m_containBox.width + 100,m_containBox.height + 120);
         m_dataGroup.invalidateList();
         m_scrollBar.pageSize = 190;
         m_scrollBar.maximum = m_dataGroup.contentHeight;
         m_scrollBar.value = 0;
      }
      
      private function onScrollHandler(param1:ScrollEvent) : void
      {
         var _loc2_:Rectangle = this.m_dataGroup.scrollRect;
         var _loc3_:int = int(param1.position);
         _loc2_.y = this.m_scrollBar.minimum + param1.position;
         this.m_dataGroup.scrollRect = _loc2_;
      }
      
      public function set itemRenderer(param1:IFactory) : void
      {
         m_dataGroup.itemRenderer = param1;
      }
      
      public function get dataProvider() : ArrayCollection
      {
         return m_dataProvider;
      }
      
      public function set dataProvider(param1:ArrayCollection) : void
      {
         this.m_dataProvider = param1;
         this.m_isDataChanged = true;
         update();
      }
      
      private function dg_itemClickHandler(param1:ItemClickEvent) : void
      {
         m_selectedIndex = param1.index;
         m_selectedLabel = param1.label;
         m_selectedItem = param1.relatedObject as ItemRenderer;
         dispatchEvent(param1.clone());
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1)
         {
            isPopUp = true;
         }
         else
         {
            destroy();
         }
      }
      
      public function get selectedLabel() : String
      {
         return m_selectedLabel;
      }
      
      public function set selectedLabel(param1:String) : void
      {
         m_selectedLabel = param1;
      }
      
      public function get selectedIndex() : int
      {
         return m_selectedIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         m_selectedIndex = param1;
      }
      
      public function get selectedItem() : Object
      {
         return m_selectedItem;
      }
   }
}

