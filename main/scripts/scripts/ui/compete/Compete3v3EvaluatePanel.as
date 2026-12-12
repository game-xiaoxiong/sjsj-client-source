package ui.compete
{
   import animation.ITween;
   import cfg.staticCFG;
   import control.DelayManage;
   import control.compete.CompeteModule;
   import control.compete.CompeteViewControl;
   import flash.events.Event;
   import ui.commonComponent.CommonWindow;
   import utils.easing.TweenUtil;
   
   public class Compete3v3EvaluatePanel extends CommonWindow implements ITween
   {
      
      private var m_playerItemVec:Vector.<CompeteEvaluatePlayerItem3v3> = new Vector.<CompeteEvaluatePlayerItem3v3>();
      
      private var m_selfPlayerItem:CompeteEvaluateSelfItem;
      
      private var m_countDownTime:int;
      
      public function Compete3v3EvaluatePanel()
      {
         super();
      }
      
      private function onHide(param1:*) : void
      {
         this.hide();
      }
      
      override protected function abs_addInit() : void
      {
         super.abs_addInit();
      }
      
      protected function onSwitchMapClearListener(param1:Event) : void
      {
         if(staticCFG.currentFightArea == 1)
         {
            this.hide();
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            m_playerItemVec.push(new CompeteEvaluatePlayerItem3v3(m_mainView["fla_mcDataItem" + _loc1_],this,_loc1_));
            _loc1_++;
         }
         m_selfPlayerItem = new CompeteEvaluateSelfItem(m_mainView["fla_mcPlayerSelf"],this,0);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "CompeteAnimation";
         mainViewClass = "Fla_Compete3v3_EvaluatePanel";
      }
      
      override protected function abs_removeInit() : void
      {
         super.abs_removeInit();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc1_:int = 0;
         super.updateWhenMainDataChange();
         CompeteModule.getInstance().competeEvaluateData.sortPlayerArr();
         _loc1_ = 0;
         while(_loc1_ < m_playerItemVec.length)
         {
            m_playerItemVec[_loc1_].update();
            _loc1_++;
         }
         m_selfPlayerItem.update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         if(CompeteModule.getInstance().competeEvaluateData.checkIsWin())
         {
            DelayManage.getInstance().doDelay(9000,onClosePanel);
         }
         else
         {
            DelayManage.getInstance().doDelay(5000,onClosePanel);
         }
      }
      
      private function onClosePanel() : void
      {
         TweenUtil.tweenTo(m_mainView,0.6,{
            "alpha":0,
            "onComplete":onHide
         });
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      override public function hide() : void
      {
         var _loc1_:int = 0;
         super.hide();
         if(m_mainView)
         {
            m_mainView.alpha = 1;
            _loc1_ = 0;
            while(_loc1_ < m_playerItemVec.length)
            {
               m_playerItemVec[_loc1_].resetUI();
               _loc1_++;
            }
         }
      }
      
      public function refresh(param1:int) : void
      {
         m_countDownTime -= param1;
         if(m_countDownTime < 0)
         {
            CompeteViewControl.getInstance().close3v3Evaluate();
         }
      }
      
      override public function show() : void
      {
         super.show();
         m_countDownTime = 5000;
      }
   }
}

