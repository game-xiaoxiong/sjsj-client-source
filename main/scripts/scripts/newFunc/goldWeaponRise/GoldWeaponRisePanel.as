package newFunc.goldWeaponRise
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   
   public class GoldWeaponRisePanel extends CommonWindow
   {
      
      public static const ITEM_NUM:int = 4;
      
      private var m_currentPage:int;
      
      private var m_vecTask:Vector.<GoldWeaponRiseTaskItem>;
      
      private var m_lotteryItemVec:Vector.<GoldWeaponRiseLotteryItems>;
      
      private var m_prePage:SimpleButton;
      
      private var m_nextPage:SimpleButton;
      
      private var m_numPage:F_label;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      public function GoldWeaponRisePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         super.abs_initChildrenName();
         m_mainView.x = 85;
         m_mainView.y = -15;
         m_currentPage = 1;
         m_vecTask = new Vector.<GoldWeaponRiseTaskItem>();
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            m_vecTask.push(new GoldWeaponRiseTaskItem(m_mainView["fla_taskItem" + _loc2_]));
            _loc2_++;
         }
         var _loc1_:MovieClip = m_mainView["fla_mcPageOptions"] as MovieClip;
         m_prePage = _loc1_["fla_btnPrePage"] as SimpleButton;
         m_prePage.addEventListener("click",onPrePage);
         m_nextPage = _loc1_["fla_btnNextPage"] as SimpleButton;
         m_nextPage.addEventListener("click",onNextPage);
         m_numPage = new F_label(m_mainView["fla_mcPageOptions"]["fla_txtPageNum"] as TextField);
         m_curPage = 1;
         this.m_lotteryItemVec = new Vector.<GoldWeaponRiseLotteryItems>();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            this.m_lotteryItemVec.push(new GoldWeaponRiseLotteryItems(m_mainView["fla_mcLotteryItem" + _loc2_] as MovieClip,_loc2_ + 1));
            _loc2_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GoldWeaponRise";
         mainViewClass = "GoldWeaponRisePanel";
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
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            update();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         _loc2_ = 0;
         if(!m_mainView)
         {
            return;
         }
         GoldWeaponRiseControl.getInstance().sortTask();
         var _loc1_:Array = GoldWeaponRiseControl.getInstance().taskRewardList;
         var _loc3_:int = int(GoldWeaponRiseControl.getInstance().taskRewardList.length);
         if(_loc3_ % 4 == 0)
         {
            this.m_maxPage = _loc3_ / 4;
         }
         else
         {
            this.m_maxPage = int(_loc3_ / 4) + 1;
         }
         m_numPage.text = m_curPage + "/" + m_maxPage;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _index = (m_curPage - 1) * 4 + _loc2_;
            _loc4_ = GoldWeaponRiseControl.getInstance().taskRewardList[_index];
            m_vecTask[_loc2_].update(_loc4_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_lotteryItemVec[_loc2_].refresh();
            _loc2_++;
         }
      }
   }
}

