package newFunc.fiveYear.lottery
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import func.fireWork.lottery.FireWorkLotteryItem;
   import newFunc.fiveYear.FiveYearControl;
   import ui.commonComponent.CommonWindow;
   
   public class GalaxyGifyLottery extends CommonWindow
   {
      
      private var size:int = 4;
      
      private var m_btnClosePanel:SimpleButton;
      
      private var m_cardList:Vector.<FireWorkLotteryItem>;
      
      public function GalaxyGifyLottery()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_cardList = new Vector.<FireWorkLotteryItem>();
         _loc1_ = 0;
         while(_loc1_ < size)
         {
            m_cardList.push(new FireWorkLotteryItem(m_mainView["fla_mcLotteryItem" + _loc1_] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
         m_btnClosePanel = m_mainView["fla_btnClosePanel"];
         m_btnClosePanel.addEventListener("click",onHide);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FiveYearPanel";
         mainViewClass = "SJ_FiverYear_Lottery";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.clearAnimation();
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
      
      private function onHide(param1:MouseEvent) : void
      {
         super.hide();
         this.clearAnimation();
      }
      
      public function update() : void
      {
         var _list:Array;
         var i:int;
         if(!m_mainView)
         {
            return;
         }
         this.clearAnimation();
         _list = FiveYearControl.getInstance().m_lotteryGiftList;
         i = 0;
         while(i < size)
         {
            m_cardList[i].setCardPosition(_list.length);
            m_cardList[i].update(_list[i]);
            i = i + 1;
         }
         setTimeout(function():void
         {
            updateButton(true);
         },_list.length * 100);
      }
      
      public function clearAnimation() : void
      {
         var _loc1_:int = 0;
         updateButton(false);
         _loc1_ = 0;
         while(_loc1_ < size)
         {
            m_cardList[_loc1_].resetData();
            _loc1_++;
         }
      }
      
      private function updateButton(param1:Boolean) : void
      {
         m_btnClosePanel.visible = param1;
      }
   }
}

