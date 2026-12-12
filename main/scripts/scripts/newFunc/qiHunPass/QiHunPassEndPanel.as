package newFunc.qiHunPass
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   
   public class QiHunPassEndPanel extends CommonWindow implements ITween
   {
      
      private var m_itemVec:Vector.<QiHunPassGridItem>;
      
      private var m_mcResult:MovieClip;
      
      private var m_data:Array;
      
      public function QiHunPassEndPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mcResult = m_mainView["fla_mcEndResult"];
         m_mcResult.gotoAndStop(1);
         m_itemVec = new Vector.<QiHunPassGridItem>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_itemVec.push(new QiHunPassGridItem(m_mainView["fla_mcItem" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1,3));
            _loc1_++;
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:QiHunPassGridItem in m_itemVec)
         {
            _loc2_.refresh(param1);
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         if(m_mainView)
         {
            m_data = QiHunPassControl.getInstance().m_resultList;
            if(QiHunPassControl.getInstance().m_endResult)
            {
               m_mcResult.gotoAndStop(2);
               if(m_data != null)
               {
                  _loc1_ = 0;
                  while(_loc1_ < 8)
                  {
                     m_itemVec[_loc1_].setCardPosition(m_data.length);
                     m_itemVec[_loc1_].update(m_data[_loc1_]);
                     _loc1_++;
                  }
               }
            }
            else
            {
               m_mcResult.gotoAndStop(1);
               _loc1_ = 0;
               while(_loc1_ < 8)
               {
                  m_itemVec[_loc1_].update(null);
                  _loc1_++;
               }
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "QiHunPassPanel";
         mainViewClass = "SJ_QiHunPass_End";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override public function hide() : void
      {
         TweenControl.getInstance().removeTween(this);
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         TweenControl.getInstance().removeTween(this);
         TweenControl.getInstance().addTween(this);
         this.update();
      }
   }
}

