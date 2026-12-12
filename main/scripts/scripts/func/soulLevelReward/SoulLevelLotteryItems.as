package func.soulLevelReward
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.window.F_lottery;
   
   public class SoulLevelLotteryItems
   {
      
      protected var ITEM_NUM:int = 5;
      
      private var m_index:int;
      
      protected var m_content:MovieClip;
      
      protected var m_lottery:F_lottery;
      
      private var m_callback:Function;
      
      private var m_isLottery:Boolean;
      
      public function SoulLevelLotteryItems(param1:MovieClip, param2:int, param3:int = 5)
      {
         super();
         this.m_index = param2;
         this.m_content = param1;
         ITEM_NUM = param3;
         this.initItem();
      }
      
      protected function initItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:F_absGrid = null;
         var _loc4_:PropBaseData = null;
         m_lottery = new F_lottery();
         m_lottery.dstRound = 3;
         m_lottery.originTime = 50;
         m_lottery.deltaTime = 10;
         _loc3_ = 1;
         while(_loc3_ <= ITEM_NUM)
         {
            _loc2_ = m_content["fla_mcItem" + _loc3_] as MovieClip;
            _loc1_ = new F_absGrid(0,_loc2_["fla_mcIcon"] as MovieClip);
            _loc4_ = SoulLevelLotteryControl.getInstance().getRewardById(_loc3_ + m_index * ITEM_NUM);
            _loc1_.addOrUpdateIcon(_loc4_);
            m_lottery.pushItem(_loc2_);
            if(!_loc4_)
            {
               m_lottery.setLock(_loc3_,true);
            }
            _loc3_++;
         }
      }
      
      public function rotateStart() : void
      {
         if(m_isLottery)
         {
            PromptControl.getInstance().autoDestroyText("请稍等");
            return;
         }
         m_isLottery = true;
         m_lottery.curIndex = 0;
         m_lottery.moveStart();
      }
      
      public function rotateStop(param1:int, param2:Function = null) : void
      {
         m_isLottery = false;
         m_callback = param2;
         m_lottery.addEventListener("complete",onRotateEnd);
         m_lottery.moveStop(param1 - m_index * ITEM_NUM - 1);
      }
      
      private function onRotateEnd(param1:Event) : void
      {
         m_isLottery = false;
         m_lottery.removeEventListener("complete",onRotateEnd);
         if(m_callback != null)
         {
            m_callback();
            m_callback = null;
         }
      }
   }
}

