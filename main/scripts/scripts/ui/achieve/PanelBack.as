package ui.achieve
{
   import control.AchieveControl;
   import control.data.DataMedalControl;
   import data.medal.MedalModel;
   import flash.display.MovieClip;
   import ui.prompt.PromptControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_tabBar;
   import wx.collections.ArrayCollection;
   import wx.events.ItemClickEvent;
   
   public class PanelBack extends F_displayPlugin
   {
      
      private var m_view:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_mc1:MovieClip;
      
      private var m_currentPage:int;
      
      private var m_subBar:F_tabBar;
      
      private var m_subPage:int;
      
      private var BackListPanel:AchieveBackList;
      
      private var m_dataProvider:ArrayCollection = new ArrayCollection();
      
      private var m_mcRed:MovieClip;
      
      private var showPage:Array = [];
      
      private var m_passList:Array;
      
      public function PanelBack(param1:MovieClip)
      {
         super(param1);
         m_view = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_view["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_view["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_view["fla_btnPage3"]);
         m_tabBar.pushSimpleBtn(m_view["fla_btnPage4"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_view["fla_mc1"];
         m_subBar = new F_tabBar();
         m_subBar.pushSimpleBtn(m_mc1["fla_btnSub1"]);
         m_subBar.pushSimpleBtn(m_mc1["fla_btnSub2"]);
         m_subBar.addEventListener("itemClick",onSubItemClick);
         m_mcRed = m_view["fla_mcRed"];
         m_subPage = 1;
         showPage.push(m_currentPage);
         initMissPass();
         update();
      }
      
      private function initMissPass() : void
      {
         BackListPanel = new AchieveBackList(m_mc1["fla_mcOutputLayer"],m_mc1["fla_mcScroll"]);
         BackListPanel.itemRenderer = new AchieveBackRender();
      }
      
      public function updateList() : void
      {
         var _loc3_:Array = null;
         var _loc1_:int = 0;
         var _loc2_:Object = null;
         m_dataProvider.removeAllItem();
         m_passList = MedalModel.getInstance().passMissList;
         if(m_passList)
         {
            _loc1_ = 0;
            while(_loc1_ < m_passList.length)
            {
               _loc3_ = [];
               _loc3_ = m_passList[_loc1_];
               _loc3_[3] = m_subPage;
               _loc2_ = DataMedalControl.getInstance().getRewardDataByPassId(_loc3_[0],m_subPage);
               if(_loc2_)
               {
                  m_dataProvider.addItem(_loc3_);
               }
               _loc1_++;
            }
            BackListPanel.dataProvider = m_dataProvider;
         }
      }
      
      private function onRenderClickHandler(param1:ItemClickEvent) : void
      {
      }
      
      private function onSubItemClick(param1:ItemClickEvent) : void
      {
         m_subPage = this.m_subBar.selectIndex;
         update();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         m_currentPage = this.m_tabBar.selectIndex;
         if(showPage.indexOf(m_currentPage) == -1)
         {
            showPage.push(m_currentPage);
         }
         update();
      }
      
      public function update() : void
      {
         m_mcRed.visible = false;
         if(!m_mc1)
         {
            return;
         }
         if(AchieveControl.getInstance().red && showPage.indexOf(m_currentPage) == -1)
         {
            m_mcRed.visible = true;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_subBar.setSelectIndexWithoutDispatchEvent(m_subPage);
               updateList();
               break;
            case 1:
            case 2:
            case 3:
               m_currentPage = 1;
               this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
               PromptControl.getInstance().autoDestroyText("敬请期待！！！");
         }
      }
   }
}

