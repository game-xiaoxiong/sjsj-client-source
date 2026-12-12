package ui.godSelected.panel.lottery
{
   import animation.ITween;
   import control.TweenControl;
   import data.GameData;
   import data.propData.WeaponGhostData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   
   public class QiHunLotteryFive extends CommonWindow implements ITween
   {
      
      private var size:int = 5;
      
      private var m_mcLotteryList:Vector.<QiHunLotteryItem>;
      
      private var m_list:Array;
      
      private var m_type:int;
      
      private var m_btnClose:SimpleButton;
      
      public function QiHunLotteryFive()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.y = 150;
         m_mcLotteryList = new Vector.<QiHunLotteryItem>();
         _loc1_ = 0;
         while(_loc1_ < size)
         {
            m_mcLotteryList.push(new QiHunLotteryItem(m_mainView["fla_mcItem" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
         m_btnClose = m_mainView["fla_btnClosePanel"] as SimpleButton;
         m_btnClose.addEventListener("click",onHide);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         TweenControl.getInstance().addTween(this);
         update();
      }
      
      override public function hide() : void
      {
         TweenControl.getInstance().removeTween(this);
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:WeaponGhostData = null;
         if(!m_mainView)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < size)
         {
            m_mcLotteryList[_loc1_].resetData();
            m_mcLotteryList[_loc1_].resetType(m_type);
            _loc1_++;
         }
         if(m_list != null)
         {
            _loc2_ = 0;
            while(_loc2_ < m_list.length)
            {
               m_mcLotteryList[_loc2_].setCardPosition(m_list.length);
               _loc4_ = int(m_list[_loc2_]);
               _loc3_ = GameData.g_weaponGhostList.getProp(_loc4_);
               m_mcLotteryList[_loc2_].update(_loc3_);
               _loc2_++;
            }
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
         if(param1 == "WeaponGhostSearch")
         {
            m_type = 1;
         }
         else if(param1 == "WeaponGhostAppraisal")
         {
            m_type = 2;
         }
         this.update();
      }
      
      private function onHide(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:QiHunLotteryItem in m_mcLotteryList)
         {
            _loc2_.grid.render(param1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

