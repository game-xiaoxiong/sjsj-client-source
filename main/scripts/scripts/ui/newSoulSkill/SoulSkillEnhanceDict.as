package ui.newSoulSkill
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class SoulSkillEnhanceDict extends CommonWindow
   {
      
      private static const ITEM_NUM:int = 20;
      
      private var m_enchanceItemVec:Vector.<SoulSkillEnhanceDictItem>;
      
      private var m_currentBtn:int = 1;
      
      private var m_tabBar:F_tabBar;
      
      private var m_maxPage:int;
      
      private var m_curPage:int;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_qualityList:Object;
      
      private var m_list:Object;
      
      public function SoulSkillEnhanceDict()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_enchanceItemVec = new Vector.<SoulSkillEnhanceDictItem>();
         _loc1_ = 0;
         while(_loc1_ < 20)
         {
            m_enchanceItemVec.push(new SoulSkillEnhanceDictItem(m_mainView["fla_mcItem" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn3"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_btnPageUp = m_mainView["fla_mcPage"]["fla_btnPageUp"] as SimpleButton;
         m_btnPageDown = m_mainView["fla_mcPage"]["fla_btnPageDown"] as SimpleButton;
         m_textPage = new F_label(m_mainView["fla_mcPage"]["fla_textPage"] as TextField);
         m_curPage = 1;
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
         (m_mainView["fla_mcPage"] as MovieClip).visible = false;
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentBtn = this.m_tabBar.selectIndex;
         this.update();
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            update();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulSkillPanel";
         mainViewClass = "Fla_SkillSlotEnhanc_Dict";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentBtn);
         this.m_qualityList = SoulSkillControl.getInstance().qualityCfgList;
         this.m_list = SoulSkillControl.getInstance().ciTiaoCfgList;
         _loc1_ = 0;
         while(_loc1_ < 20)
         {
            m_enchanceItemVec[_loc1_].update(m_list[_loc1_ + 1],m_currentBtn);
            _loc1_++;
         }
         m_maxPage = (this.m_list.length + 20 - 1) / 20;
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         m_textPage.text = m_curPage + "/" + m_maxPage;
      }
   }
}

