package func.fireWork.lottery
{
   import flash.display.MovieClip;
   import newFunc.newPlayerSave.NewPlayerSaveControl;
   import ui.commonComponent.CommonWindow;
   
   public class FireWorkLottery extends CommonWindow
   {
      
      private var m_mcOneLottery:FireWorkLotteryItem;
      
      public function FireWorkLottery()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcOneLottery = new FireWorkLotteryItem(m_mainView["fla_mcLotteryItemOne"] as MovieClip,0);
         m_mcOneLottery.visible = false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewPlayerSave2";
         mainViewClass = "SJ_NewPlayerSave_Lottery";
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
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:Array = NewPlayerSaveControl.getInstance().lotteryResultList;
         m_mcOneLottery.visible = false;
         m_mcOneLottery.resetData();
         m_mcOneLottery.update(_loc1_[0]);
      }
   }
}

