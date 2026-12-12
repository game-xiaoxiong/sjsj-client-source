package newFunc.qiHunPass
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   
   public class QiHunPassRewardPanel extends CommonWindow implements ITween
   {
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 5;
      
      private var m_itemVec:Vector.<QiHunPassRewardItem>;
      
      private var m_list:Array = [];
      
      public function QiHunPassRewardPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 150;
         m_mainView.y = 50;
         m_itemVec = new Vector.<QiHunPassRewardItem>();
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            m_itemVec.push(new QiHunPassRewardItem(m_mainView["fla_mcTask" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_list = QiHunPassControl.getInstance().getTaskCFGArr();
         _loc1_ = 0;
         while(_loc1_ < this.m_pageSize)
         {
            m_itemVec[_loc1_].update(m_list[_loc1_]);
            _loc1_++;
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:QiHunPassRewardItem in m_itemVec)
         {
            _loc2_.refresh(param1);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "QiHunPassPanel";
         mainViewClass = "SJ_QiHunPass_Reward";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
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
         TweenControl.getInstance().removeTween(this);
         TweenControl.getInstance().addTween(this);
         update();
      }
   }
}

