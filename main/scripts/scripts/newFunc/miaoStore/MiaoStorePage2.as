package newFunc.miaoStore
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.fishinginsongjiang.FishingInSongJiangControll;
   import func.fishinginsongjiang.food.FoodTemptationItem;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class MiaoStorePage2
   {
      
      private var NUM:int = 5;
      
      private var m_content:MovieClip;
      
      private var m_vecItem:Vector.<FoodTemptationItem>;
      
      private var m_mcPage:MovieClip;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_bagNumLabel:F_label;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 1;
      
      public function MiaoStorePage2(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         this.m_content.visible = param1;
         if(param1)
         {
            _loc2_ = 0;
            while(_loc2_ < NUM)
            {
               m_vecItem[_loc2_].initListener((m_curPage - 1) * NUM + _loc2_ + 1);
               _loc2_++;
            }
         }
         this.m_bagNumLabel.htmlText = "<font color=\'#FFBA60\'>" + m_curPage + "</font>/ " + m_maxPage;
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         m_vecItem = new Vector.<FoodTemptationItem>();
         _loc1_ = 0;
         while(_loc1_ < NUM)
         {
            m_vecItem.push(new FoodTemptationItem(m_content["fla_mcItem" + _loc1_]));
            m_vecItem[_loc1_].initListener((m_curPage - 1) * NUM + _loc1_ + 1);
            _loc1_++;
         }
         m_mcPage = m_content["fla_mcPage"];
         m_prePageBtn = new F_button(m_mcPage["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_mcPage["fla_btnNextPage"]);
         m_bagNumLabel = new F_label(m_mcPage["fla_textPageNum"]);
         m_prePageBtn.addEventListener("click",onPrePageBtnClick);
         m_nextPageBtn.addEventListener("click",onNextPageBtnClick);
         m_maxPage = (FishingInSongJiangControll.instance.getAllNum() + NUM - 1) / NUM;
         if(m_maxPage < 2)
         {
            m_mcPage.visible = false;
         }
         else
         {
            m_mcPage.visible = true;
         }
      }
      
      private function onPrePageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage -= 1;
            this.visible = true;
         }
      }
      
      private function onNextPageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage += 1;
            this.visible = true;
         }
      }
   }
}

