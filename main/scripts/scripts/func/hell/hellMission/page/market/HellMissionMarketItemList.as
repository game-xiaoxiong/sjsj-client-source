package func.hell.hellMission.page.market
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapLevelConfigData;
   import func.hell.hellMap.data.HellMapLevelConfigDataItem;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.text.F_label;
   
   public class HellMissionMarketItemList
   {
      
      private var m_content:MovieClip;
      
      private var m_expBar:MovieClip;
      
      private var m_nationName:F_label;
      
      private var m_txtPage:F_label;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_items:Vector.<HellMissionMarketItem>;
      
      private var m_curPageNum:int;
      
      private var m_maxPageNum:int;
      
      private var m_mcCamp:MovieClip;
      
      private var m_progress:F_progressBar;
      
      private var m_txtNum:F_label;
      
      public function HellMissionMarketItemList(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_items = new Vector.<HellMissionMarketItem>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_items.push(new HellMissionMarketItem(m_content["fla_mcItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_progress = new F_progressBar(m_content["fla_mcExpBar"] as MovieClip);
         m_progress.maxValue = 20;
         m_nationName = new F_label(m_content["fla_txtPrice"] as TextField);
         m_txtPage = new F_label(m_content["fla_txtPage"] as TextField);
         m_btnPrePage = m_content["fla_btnLeft"] as SimpleButton;
         m_btnPrePage.addEventListener("click",onPageChange);
         m_btnNextPage = m_content["fla_btnRight"] as SimpleButton;
         m_btnNextPage.addEventListener("click",onPageChange);
         m_mcCamp = m_content["fla_mcCamp"];
         m_mcCamp.gotoAndStop(1);
         m_txtNum = new F_label(m_content["fla_txtName"]);
         m_txtNum.text = "";
         m_curPageNum = 1;
         refresh();
      }
      
      private function onPageChange(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case m_btnPrePage:
               if(m_curPageNum > 1)
               {
                  m_curPageNum = m_curPageNum - 1;
                  refreshPage();
               }
               break;
            case m_btnNextPage:
               if(m_curPageNum < m_maxPageNum)
               {
                  m_curPageNum = m_curPageNum + 1;
                  refreshPage();
               }
         }
      }
      
      public function refresh() : void
      {
         if(m_progress == null)
         {
            return;
         }
         var _loc2_:int = HellMapControl.getInstance().funcData.camp;
         var _loc1_:int = HellMapControl.getInstance().funcData.reputation;
         var _loc3_:HellMapLevelConfigDataItem = HellMapLevelConfigData.getInstance().getItemByReputation(_loc1_);
         m_progress.maxValue = _loc3_.reputationEnd;
         m_progress.nowValue = _loc1_;
         m_mcCamp.gotoAndStop(_loc2_);
         m_nationName.text = _loc3_.titleName;
         m_txtNum.text = HellMapControl.getInstance().funcData.exchangeNum.toString();
         m_maxPageNum = (MarketXMLData.getInstance().getRewardCount(_loc2_) - 1) / 8 + 1;
         this.refreshPage();
      }
      
      private function refreshPage() : void
      {
         var _loc1_:HellItemData = null;
         var _loc3_:int = 0;
         m_txtPage.text = m_curPageNum + "/" + m_maxPageNum;
         var _loc4_:int = HellMapControl.getInstance().funcData.camp;
         var _loc2_:int = (m_curPageNum - 1) * 8;
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            _loc1_ = MarketXMLData.getInstance().getRewardByNationAndIndex(_loc4_,_loc3_ + _loc2_);
            m_items[_loc3_].resetItem(_loc1_);
            _loc3_++;
         }
      }
      
      public function set exp(param1:int) : void
      {
      }
      
      public function updateIcon(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(m_items)
         {
            _loc3_ = int(m_items.length);
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               m_items[_loc2_].updateIcon(param1);
               _loc2_++;
            }
         }
      }
   }
}

