package func.yunTai
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   
   public class YunTaiLottery extends CommonWindow
   {
      
      private var m_mcOneLottery:YTLotteryItem;
      
      private var m_resurceName:String = "";
      
      private var m_mainViewClass:String = "";
      
      private var m_list:Array;
      
      public function YunTaiLottery()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcOneLottery = new YTLotteryItem(m_mainView["fla_mcLotteryItemOne"] as MovieClip,0);
         m_mcOneLottery.visible = false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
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
         m_mcOneLottery.visible = false;
         m_mcOneLottery.resetData();
         if(m_list != null)
         {
            m_mcOneLottery.setCardPosition(m_list.length);
            m_mcOneLottery.update(m_list[0]);
         }
      }
      
      public function setData(param1:Array) : void
      {
         this.m_list = param1;
         this.update();
      }
      
      public function setResource(param1:String, param2:String) : void
      {
         resourceName = param1;
         mainViewClass = param2;
      }
   }
}

