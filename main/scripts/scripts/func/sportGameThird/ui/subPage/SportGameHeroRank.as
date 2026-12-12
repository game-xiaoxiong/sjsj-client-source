package func.sportGameThird.ui.subPage
{
   import flash.display.MovieClip;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.protocal.SportSend;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class SportGameHeroRank extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_tabBar1:F_tabBar;
      
      private var m_currentPage1:int;
      
      private var m_mcNoPeople:MovieClip;
      
      private var m_rankVec:Vector.<SportGameHeroRankItem>;
      
      private var m_data:Array;
      
      public function SportGameHeroRank()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_tabBar1 = new F_tabBar();
         m_tabBar1.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar1.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar1.pushSimpleBtn(m_mainView["fla_btn3"]);
         m_tabBar1.pushSimpleBtn(m_mainView["fla_btn4"]);
         m_tabBar1.addEventListener("itemClick",onItemClick1);
         m_currentPage1 = 1;
         m_mcNoPeople = m_mainView["fla_mcNoPeople"];
         m_rankVec = new Vector.<SportGameHeroRankItem>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_rankVec.push(new SportGameHeroRankItem(m_mainView["fla_mcRankItem" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SportGameThirdSelf";
         mainViewClass = "SportGameThirdSelf_HeroRank_Mc";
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
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         SportSend.requestHeroRank(this.m_currentPage);
      }
      
      private function onItemClick1(param1:ItemClickEvent) : void
      {
         this.m_currentPage1 = this.m_tabBar1.selectIndex;
         this.update();
      }
      
      public function update() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         m_data = SportGameThirdControl.getInstance().m_heroList;
         if(m_data.length > 0)
         {
            _loc1_ = m_data[this.m_currentPage1];
            _loc2_ = 0;
            while(_loc2_ < 10)
            {
               m_rankVec[_loc2_].update(_loc1_[_loc2_]);
               _loc2_++;
            }
            m_mcNoPeople.visible = _loc1_.length <= 0;
         }
      }
   }
}

