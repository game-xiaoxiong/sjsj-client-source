package func.soulStarSplendor
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import ui.commonComponent.CommonFilterPack;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.easing.TweenUtil;
   
   public class soulStarSplendorLotteryRewardsItem extends F_absGrid
   {
      
      public var LotteryId:int;
      
      public var ItemData:PropBaseData;
      
      private var m_mcLock:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_tip:F_itemTip;
      
      private var m_lock:Boolean;
      
      private var m_select:Boolean;
      
      private var m_taskNum:int;
      
      private var m_rare:int;
      
      private var m_txtCount:F_label;
      
      private var m_count:int;
      
      private var m_brightTransform:CommonFilterPack;
      
      public function soulStarSplendorLotteryRewardsItem(param1:int, param2:MovieClip)
      {
         super(param1,param2);
         m_brightTransform = new CommonFilterPack(param2);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         m_mcSelect = m_grid["fla_mcSelect"];
         m_mcSelect.visible = false;
         m_txtCount = new F_label(m_grid["fla_txtCount"] as TextField);
         m_txtCount.text = "";
      }
      
      public function set select(param1:Boolean) : void
      {
         m_select = param1;
         m_mcSelect.visible = param1;
      }
      
      public function showBirght() : void
      {
         TweenUtil.tweenTo(m_brightTransform,0.5,{
            "brightness":175,
            "onComplete":brightDown
         });
      }
      
      private function brightDown(param1:*) : void
      {
         TweenUtil.tweenTo(m_brightTransform,0.8,{"brightness":0});
         this.select = true;
      }
      
      public function setCountTxt() : void
      {
         m_txtCount.text = "";
         resetCount();
         if(m_count > 1)
         {
            m_txtCount.text = "x" + m_count;
         }
      }
      
      private function resetCount() : void
      {
         var _loc1_:int = 0;
         m_count = 0;
         _loc1_ = 0;
         while(_loc1_ < SoulStarSplendorControl.getInstance().lotteryList.length)
         {
            if(LotteryId == SoulStarSplendorControl.getInstance().lotteryList[_loc1_])
            {
               m_count += 1;
            }
            _loc1_++;
         }
      }
      
      public function get select() : Boolean
      {
         return m_select;
      }
      
      public function set lock(param1:Boolean) : void
      {
      }
      
      public function get lock() : Boolean
      {
         return m_lock;
      }
      
      public function set isRare(param1:int) : void
      {
         m_rare = param1;
      }
      
      public function set TaskNum(param1:int) : void
      {
      }
      
      public function get TaskNum() : int
      {
         return m_taskNum;
      }
   }
}

