package func.dragonVally.ui.dragonValley.dragonMedal
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class MedalCondition
   {
      
      public static const ITEM_NUM:int = 5;
      
      private var m_content:MovieClip;
      
      private var m_10Reward:MedalRewardItem;
      
      private var m_16Reward:MedalRewardItem;
      
      private var m_rewardItems:Vector.<MedalRewardItem>;
      
      private var m_prePage:SimpleButton;
      
      private var m_nextPage:SimpleButton;
      
      private var m_numPage:F_label;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_control:MedalControl;
      
      public function MedalCondition(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc2_:int = 0;
         m_10Reward = new MedalRewardItem(m_content["fla_mc10Reward"] as MovieClip,1);
         m_16Reward = new MedalRewardItem(m_content["fla_mc16Reward"] as MovieClip,1);
         m_rewardItems = new Vector.<MedalRewardItem>();
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            m_rewardItems.push(new MedalRewardItem(m_content["fla_mcItem" + _loc2_] as MovieClip,2));
            _loc2_++;
         }
         var _loc1_:MovieClip = m_content["fla_mcPageOptions"] as MovieClip;
         m_prePage = _loc1_["fla_btnPrePage"] as SimpleButton;
         m_prePage.addEventListener("click",onPrePage);
         m_nextPage = _loc1_["fla_btnNextPage"] as SimpleButton;
         m_nextPage.addEventListener("click",onNextPage);
         m_numPage = new F_label(_loc1_["fla_txtPageNum"] as TextField);
         m_control = MedalControl.getInstance();
         m_curPage = 1;
         m_maxPage = (m_control.getSingleDataLength() + m_rewardItems.length - 1) / m_rewardItems.length;
         refresh();
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            refreshItems();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            refreshItems();
         }
      }
      
      private function refreshItems() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:Array = null;
         m_numPage.text = m_curPage + "/" + m_maxPage;
         var _loc4_:int = int(m_rewardItems.length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc1_ = _loc3_ + (m_curPage - 1) * _loc4_;
            _loc2_ = m_control.getSingleDataById(_loc1_);
            m_rewardItems[_loc3_].data = _loc2_;
            if(_loc2_)
            {
               m_rewardItems[_loc3_].select = m_control.condition_select == int(_loc2_[0]["id"]);
            }
            _loc3_++;
         }
      }
      
      public function refresh() : void
      {
         MedalControl.getInstance().refreshSort();
         var _loc1_:Object = m_control.getTotalDataById(10);
         m_10Reward.data = [_loc1_];
         _loc1_ = m_control.getTotalDataById(30);
         m_16Reward.data = [_loc1_];
         refreshItems();
      }
   }
}

