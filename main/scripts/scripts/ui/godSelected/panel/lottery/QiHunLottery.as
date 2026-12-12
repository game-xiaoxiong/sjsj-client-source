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
   
   public class QiHunLottery extends CommonWindow implements ITween
   {
      
      private var m_mcOneLottery:QiHunLotteryItem;
      
      private var m_list:Array;
      
      private var m_type:int;
      
      private var m_btnClose:SimpleButton;
      
      public function QiHunLottery()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.y = 150;
         m_mcOneLottery = new QiHunLotteryItem(m_mainView["fla_mcItem"] as MovieClip,0);
         m_mcOneLottery.visible = false;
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
         var _loc2_:int = 0;
         var _loc1_:WeaponGhostData = null;
         if(!m_mainView)
         {
            return;
         }
         m_mcOneLottery.visible = false;
         m_mcOneLottery.resetData();
         m_mcOneLottery.resetType(m_type);
         if(m_list != null)
         {
            m_mcOneLottery.setCardPosition(m_list.length);
            _loc2_ = int(m_list[0]);
            _loc1_ = GameData.g_weaponGhostList.getProp(_loc2_);
            m_mcOneLottery.update(_loc1_);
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
         if(m_mcOneLottery && m_mcOneLottery.visible)
         {
            m_mcOneLottery.grid.render(param1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

