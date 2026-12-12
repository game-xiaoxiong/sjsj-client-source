package func.chaosDemo
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   
   public class CDRankPanel extends CommonWindow
   {
      
      private var m_itemVec:Vector.<CDRankItem>;
      
      private var m_gridItem:Vector.<CDRankRewardItem>;
      
      private var m_txtMyRank:TextField;
      
      private var m_txtMyName:TextField;
      
      private var m_txtMyDmg:TextField;
      
      private var _mcPage:MovieClip;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 10;
      
      private var m_list:Array;
      
      public function CDRankPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_itemVec = new Vector.<CDRankItem>();
         m_gridItem = new Vector.<CDRankRewardItem>();
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            if(_loc1_ < 5)
            {
               m_gridItem.push(new CDRankRewardItem(m_mainView["fla_mcRewardItem" + (_loc1_ + 1)],_loc1_ + 1));
            }
            m_itemVec.push(new CDRankItem(m_mainView["fla_mcRankItem" + (_loc1_ + 1)],_loc1_ + 1));
            _loc1_++;
         }
         m_txtMyRank = m_mainView["fla_txtMyRank"];
         m_txtMyRank.text = "我的排名:暂无";
         m_txtMyName = m_mainView["fla_txtMyName"];
         m_txtMyName.text = GameData.me.name;
         m_txtMyDmg = m_mainView["fla_txtMyDmg"];
         m_txtMyDmg.text = "0";
         _mcPage = m_mainView["fla_mcPage"];
         m_btnPrePage = _mcPage["fla_btnPrePage"];
         m_btnNextPage = _mcPage["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _mcPage["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_list = ChaosDemoControl.getInstance().m_rankList;
         var _loc1_:int = int(m_list.length);
         this.m_maxPage = _loc1_ / this.m_pageSize;
         if(_loc1_ % this.m_pageSize != 0)
         {
            this.m_maxPage += 1;
         }
         this.m_curPage = 1;
         this.refreshPage();
         m_txtMyDmg.text = ChaosDemoControl.getInstance().m_totalSelfDmg;
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(this.m_curPage > 1)
         {
            this.m_curPage--;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(this.m_curPage < this.m_maxPage)
         {
            this.m_curPage++;
            refreshPage();
         }
      }
      
      public function refreshPage() : void
      {
         if(this.m_maxPage == 0)
         {
            this.m_curPage = 0;
         }
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      private function refreshView() : void
      {
         var _loc4_:CDRankItem = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc2_ = 0;
         while(_loc2_ < this.m_pageSize)
         {
            _loc4_ = m_itemVec[_loc2_];
            _loc4_.setData(m_list[_loc2_ + _loc1_]);
            _loc2_++;
         }
         if(m_list.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < this.m_pageSize)
            {
               if(m_list[_loc3_ + _loc1_])
               {
                  if(m_list[_loc3_ + _loc1_][1] == GameData.me.name)
                  {
                     m_txtMyRank.text = "我的排名:" + m_list[_loc3_ + _loc1_][0];
                  }
               }
               _loc3_++;
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ChaosDemoPanel";
         mainViewClass = "SJ_ChaosDemo_DMGRank";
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
   }
}

