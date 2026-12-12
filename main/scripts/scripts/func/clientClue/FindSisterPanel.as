package func.clientClue
{
   import animation.motion.MotionObjectPool;
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import ui.commonComponent.CommonWindow;
   import utils.CommonUtils;
   
   public class FindSisterPanel extends CommonWindow
   {
      
      private var m_findSisterId:int;
      
      private var m_timeBoard:FindSisterTimeBoard;
      
      private var m_bgReset:ResetBitmap;
      
      private var m_arr:Array;
      
      private var m_shineItem:ClueShineMc;
      
      public function FindSisterPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function get findSisterId() : int
      {
         return m_findSisterId;
      }
      
      public function set findSisterId(param1:int) : void
      {
         m_findSisterId = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_timeBoard = new FindSisterTimeBoard(m_mainView["fla_mcTimeBoard"],this,0);
         m_timeBoard.addEventListener("close",onCheckResult);
         m_bgReset = new ResetBitmap();
         m_mainView["fla_mcBgHolder"].addChild(m_bgReset);
         m_arr = [];
      }
      
      private function onCheckResult(param1:Event) : void
      {
         this.hide();
         if(m_findSisterId == 100)
         {
            ClientClueControl.getInstance().checkWaResult();
         }
         else
         {
            ClientClueControl.getInstance().checkResult();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FindYourSister";
         mainViewClass = "FindYourSister_CatchItem_Mc";
         hasMask = true;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         var _loc1_:int = 0;
         var _loc2_:FindYourSisterItem = null;
         super.updateWhenHide();
         _loc1_ = 0;
         while(_loc1_ < m_arr.length)
         {
            MotionObjectPool.recycleObject(m_arr[_loc1_]);
            _loc2_ = m_arr[_loc1_];
            if(_loc2_.content.parent)
            {
               _loc2_.content.parent.removeChild(_loc2_.content);
            }
            _loc1_++;
         }
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:FindYourSisterItem = null;
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         super.updateWhenShow();
         var _loc7_:FindSisterConfigDataItem = FindSisterConfigData.getInstance().getItem(m_findSisterId);
         if(m_findSisterId == 100)
         {
            if(m_shineItem == null)
            {
               m_shineItem = new ClueShineMc(null,this,0);
            }
            m_shineItem.addEventListener("complete",onComplete);
            m_shineItem.startLoad();
            m_timeBoard.start(100,30);
         }
         else
         {
            _loc6_ = _loc7_.specialNum;
            _loc5_ = 0;
            while(_loc5_ < _loc7_.otherNum)
            {
               _loc1_ = CommonUtils.getRandomInRange(1,28);
               _loc8_ = MotionObjectPool.getObject(FindYourSisterItem);
               _loc8_.resetBitmap("FindYourSister_Other" + _loc1_);
               _loc8_.isRight = false;
               _loc2_ = CommonUtils.getRandomInRange(0,1000 - _loc8_.content.width);
               _loc4_ = CommonUtils.getRandomInRange(0,560 - _loc8_.content.height);
               _loc8_.x = _loc2_;
               _loc8_.y = _loc4_;
               _loc8_.content.visible = true;
               _loc8_.content.alpha = 1;
               m_mainView.addChild(_loc8_.content);
               m_arr.push(_loc8_);
               _loc5_++;
            }
            _loc3_ = 0;
            while(_loc3_ < _loc6_)
            {
               _loc8_ = MotionObjectPool.getObject(FindYourSisterItem);
               _loc8_.resetBitmap("FindYourSister_Special" + _loc7_.specialId);
               _loc8_.isRight = true;
               _loc2_ = CommonUtils.getRandomInRange(0,1000 - _loc8_.content.width);
               _loc4_ = CommonUtils.getRandomInRange(0,560 - _loc8_.content.height);
               _loc8_.x = _loc2_;
               _loc8_.y = _loc4_;
               _loc8_.content.visible = true;
               _loc8_.content.alpha = 1;
               m_mainView.addChild(_loc8_.content);
               m_arr.push(_loc8_);
               _loc3_++;
            }
            m_timeBoard.start(_loc7_.id);
         }
         m_bgReset.getBitmapDataByStr("FindYourSister_Panel" + _loc7_.panel);
      }
      
      public function stopTime() : void
      {
         if(m_timeBoard)
         {
            m_timeBoard.stop();
         }
      }
      
      private function onComplete(param1:Event) : void
      {
         var _loc2_:int = CommonUtils.getRandomInRange(0,800);
         var _loc3_:int = CommonUtils.getRandomInRange(0,440);
         param1.currentTarget.content.x = _loc2_;
         param1.currentTarget.content.y = _loc3_;
         m_mainView.addChild(param1.currentTarget.content);
      }
   }
}

