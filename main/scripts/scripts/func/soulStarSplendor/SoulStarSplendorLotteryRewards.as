package func.soulStarSplendor
{
   import animation.ITween;
   import control.AchieveRewardControl;
   import control.TweenControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import wx.core.UIComponent;
   
   public class SoulStarSplendorLotteryRewards extends UIComponent implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_icons:Vector.<soulStarSplendorLotteryRewardsItem>;
      
      private var m_item:soulStarSplendorLotteryRewardsItem;
      
      private var m_curIndex:int;
      
      private var m_srcIndex:int;
      
      private var m_dstIndex:int;
      
      private var m_isToStop:Boolean;
      
      private var m_counter:int;
      
      private var m_limit:int;
      
      private var m_round:int;
      
      private var m_slowDown:Boolean;
      
      private var m_isMoving:Boolean;
      
      private var m_reward:PropBaseData;
      
      public function SoulStarSplendorLotteryRewards(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         m_icons = new Vector.<soulStarSplendorLotteryRewardsItem>();
         var _loc1_:Array = SoulStarSplendorControl.getInstance().getlotteryConfList();
         _loc3_ = 0;
         while(_loc3_ < 12)
         {
            _loc2_ = _loc1_[_loc3_];
            m_item = new soulStarSplendorLotteryRewardsItem(_loc3_,m_content["fla_mcItem" + _loc3_] as MovieClip);
            m_item.LotteryId = _loc2_["id"];
            m_item.ItemData = _loc2_["itemData"];
            m_item.addOrUpdateIcon(m_item.ItemData);
            m_icons.push(m_item);
            _loc3_++;
         }
      }
      
      public function refreshPanel(param1:int) : void
      {
         for each(m_item in m_icons)
         {
            if(m_item.TaskNum <= param1)
            {
               m_item.lock = false;
            }
            else
            {
               m_item.lock = true;
            }
         }
      }
      
      public function showFiveReward() : void
      {
         for each(m_item in m_icons)
         {
            m_item.select = false;
            if(checkShowBirght(m_item.LotteryId))
            {
               m_item.showBirght();
            }
            m_item.setCountTxt();
         }
      }
      
      public function resetCount() : void
      {
         for each(m_item in m_icons)
         {
            m_item.setCountTxt();
         }
      }
      
      private function checkShowBirght(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < SoulStarSplendorControl.getInstance().lotteryList.length)
         {
            if(param1 == SoulStarSplendorControl.getInstance().lotteryList[_loc2_])
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function moveStart() : void
      {
         if(m_isMoving)
         {
            return;
         }
         m_limit = 33;
         m_round = 0;
         m_slowDown = false;
         m_isMoving = true;
         m_srcIndex = m_curIndex;
         TweenControl.getInstance().addTween(this);
      }
      
      public function moveStop(param1:int = 0) : void
      {
         if(param1 < 0)
         {
            m_reward = null;
            m_dstIndex = -1;
            moveEnd();
         }
         else
         {
            m_isToStop = true;
            for each(m_item in m_icons)
            {
               if(m_item.LotteryId == param1)
               {
                  m_dstIndex = m_item.gridID;
                  m_reward = m_item.ItemData;
                  return;
               }
            }
            m_dstIndex = -1;
            moveEnd();
         }
      }
      
      private function moveToNext() : void
      {
         m_curIndex = m_curIndex + 1;
         if(m_curIndex >= 12)
         {
            m_curIndex = 0;
         }
         if(m_curIndex == m_srcIndex)
         {
            m_round = m_round + 1;
         }
         if(m_icons[m_curIndex].lock)
         {
            moveToNext();
         }
         else
         {
            m_icons[m_curIndex].select = true;
         }
      }
      
      private function moveEnd() : void
      {
         m_isToStop = false;
         m_isMoving = false;
         SoulStarSplendorControl.getInstance().delayUpdate = false;
         TweenControl.getInstance().removeTween(this);
         dispatchEvent(new Event("complete"));
         if(m_dstIndex >= 0)
         {
            AchieveRewardControl.getInstance().openOneInfoPanel(SoulStarSplendorControl.getInstance().lotteryItem);
            SoulStarSplendorControl.getInstance().updateBackPack();
            SoulStarSplendorControl.getInstance().updateLotteryLeftCount();
            SoulStarSplendorControl.getInstance()._isShow = true;
            SoulStarSplendorControl.getInstance().updateBtnStatus();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         m_counter += param1;
         if(m_counter < m_limit)
         {
            return;
         }
         m_counter = 0;
         if(m_slowDown)
         {
            m_limit += 20;
            if(m_curIndex == m_dstIndex)
            {
               moveEnd();
               return;
            }
         }
         else if(m_isToStop && m_round > 1 && m_dstIndex == m_curIndex)
         {
            m_slowDown = true;
         }
         m_icons[m_curIndex].select = false;
         moveToNext();
      }
   }
}

