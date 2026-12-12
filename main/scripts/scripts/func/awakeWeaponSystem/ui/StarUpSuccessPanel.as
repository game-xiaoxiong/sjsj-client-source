package func.awakeWeaponSystem.ui
{
   import control.TimeManage;
   import data.soul.SoulSlotData;
   import data.weaponSystem.WeaponStarUpConfigData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import ui.commonComponent.CommonProgressBar;
   import ui.commonComponent.CommonWindow;
   import ui.soul.soulInfo.weaponAwake.AwakeStarGroup;
   
   public class StarUpSuccessPanel extends CommonWindow
   {
      
      private var m_progressVec:Vector.<CommonProgressBar>;
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_curLevel:int;
      
      private var m_starGroup:AwakeStarGroup;
      
      private var m_txtCountDown:TextField;
      
      private var m_countDown:int = 4;
      
      private var m_curSoulSlotData:SoulSlotData;
      
      public function StarUpSuccessPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:CommonProgressBar = null;
         super.abs_initChildrenName();
         m_progressVec = new Vector.<CommonProgressBar>();
         m_starGroup = new AwakeStarGroup();
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            m_starGroup.push(m_mainView["fla_mcStar" + _loc2_]);
            _loc2_++;
         }
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            _loc3_ = new CommonProgressBar(m_mainView["fla_mcProgress" + _loc1_],null,_loc1_);
            _loc3_.initProgressBar(-142,0);
            m_progressVec.push(_loc3_);
            _loc1_++;
         }
         m_txtCountDown = m_mainView["fla_txtCountDown"];
         m_txtCountDown.visible = false;
         m_btnConfirm = m_mainView["fla_btnConfirm"];
         m_btnConfirm.addEventListener("click",onCloseClick);
      }
      
      private function onCloseClick(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      private function startCountDown() : void
      {
         TimeManage.getInstance().add(1000,updateTickCount);
      }
      
      private function updateTickCount() : void
      {
         m_countDown = m_countDown - 1;
         m_txtCountDown.visible = true;
         m_txtCountDown.text = "(" + m_countDown + ")";
         if(m_countDown <= 0)
         {
            m_txtCountDown.visible = false;
            this.hide();
         }
      }
      
      private function update() : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            m_progressVec[_loc5_].reset();
            _loc5_++;
         }
         var _loc2_:Array = ["ATK","HIT","CRIT"];
         m_starGroup.updateStarNum(m_curLevel);
         var _loc1_:Dictionary = WeaponStarUpConfigData.getInstance().calTotalAttr(m_curSoulSlotData.ball.itemId,5);
         var _loc3_:Dictionary = WeaponStarUpConfigData.getInstance().calTotalAttr(m_curSoulSlotData.ball.itemId,m_curLevel);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            m_progressVec[_loc4_].startTweenTo(_loc3_[_loc2_[_loc4_]],_loc1_[_loc2_[_loc4_]]);
            _loc4_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "StarUpSuccessPanel";
         mainViewClass = "StarUpSuccessPanel_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function openBySoulSlot(param1:SoulSlotData, param2:int) : void
      {
         m_curSoulSlotData = param1;
         m_curLevel = param2;
         this.show();
      }
   }
}

