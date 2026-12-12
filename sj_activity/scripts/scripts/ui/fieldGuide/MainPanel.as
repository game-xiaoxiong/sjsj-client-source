package ui.fieldGuide
{
   import cfg.Global;
   import control.AbsSceneManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.window.ResetUIComponent;
   import wx.events.ItemClickEvent;
   
   public class MainPanel extends ResetUIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_closeBtn:F_button;
      
      private var m_channelBtns:F_tabBar;
      
      private var m_soulPanel:SoulListPanel;
      
      private var m_rewardPanel:RewardPanel;
      
      private var m_clothesPanel:ClothesPanel;
      
      public function MainPanel()
      {
         super();
         hasMask = true;
      }
      
      override protected function initialize() : void
      {
         if(initialized)
         {
            return;
         }
         m_layer = AbsSceneManager.LAYER_ALERT;
         tabEnabled = false;
         m_resourceList = ["FieldGuide_RES"];
         m_barType = 2;
      }
      
      override protected function createChildren() : void
      {
         this.m_view = Global.g_ResourcesManager.getResForDisObj("SJ_FieldGuide_Main") as MovieClip;
         this.m_closeBtn = new F_button(this.m_view["fla_btnClose"]);
         this.m_channelBtns = new F_tabBar();
         this.m_channelBtns.pushButton(new F_button(this.m_view["fla_btnSoul"]));
         this.m_channelBtns.pushButton(new F_button(this.m_view["fla_btnZhouJiangLi"]));
         this.m_channelBtns.pushButton(new F_button(this.m_view["fla_btnClothes"]));
         this.m_soulPanel = new SoulListPanel(this.m_view["fla_mcSoulPanel"]);
         this.m_rewardPanel = new RewardPanel(this.m_view["fla_mcRewardPanel"]);
         this.m_clothesPanel = new ClothesPanel(this.m_view["fla_mcClothesPanel"]);
         this.m_soulPanel.openOrClosePanel(false);
         this.m_rewardPanel.openOrClosePanel(false);
         this.m_clothesPanel.openOrClosePanel(false);
         this.initListener();
         addElement(this.m_view);
      }
      
      private function initListener() : void
      {
         this.m_closeBtn.addEventListener(MouseEvent.CLICK,this.onClosePanel);
         this.m_channelBtns.addEventListener(ItemClickEvent.ITEM_CLICK,this.onItemClick);
         this.m_channelBtns.selectIndex = 1;
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         switch(this.m_channelBtns.selectIndex)
         {
            case 1:
               this.m_soulPanel.openOrClosePanel(true);
               this.m_rewardPanel.openOrClosePanel(false);
               this.m_clothesPanel.openOrClosePanel(false);
               break;
            case 2:
               this.m_soulPanel.openOrClosePanel(false);
               this.m_rewardPanel.openOrClosePanel(true);
               this.m_clothesPanel.openOrClosePanel(false);
               break;
            case 3:
               this.m_soulPanel.openOrClosePanel(false);
               this.m_rewardPanel.openOrClosePanel(false);
               this.m_clothesPanel.openOrClosePanel(true);
         }
      }
      
      private function onClosePanel(param1:MouseEvent) : void
      {
         this.closePanel();
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      public function closePanel() : void
      {
         hide();
      }
   }
}

