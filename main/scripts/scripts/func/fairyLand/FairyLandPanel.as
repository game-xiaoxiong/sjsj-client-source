package func.fairyLand
{
   import ui.commonComponent.CommonWindow;
   import uiComponent.tip.F_itemTip;
   
   public class FairyLandPanel extends CommonWindow
   {
      
      private var m_tip:F_itemTip;
      
      private var m_landItemVec:Vector.<FairyLandItem>;
      
      public function FairyLandPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>桃源幻境活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每个副本有固定的挑战开放时间，时间结束后该副本将关闭，请务必在开放时间内挑战。\n<font color=\'#00FF00\'>2.</font>挑战通关次数完成后，请记得手动领取奖励，每个副本奖励只能领取1次。\n<font color=\'#00FF00\'>3.</font>副本每天可挑战5次，每次消耗活力*3。";
         m_landItemVec = new Vector.<FairyLandItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_landItemVec.push(new FairyLandItem(m_mainView["fla_mcItem" + (_loc1_ + 1)],_loc1_ + 1));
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
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_landItemVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FairyLandPanel";
         mainViewClass = "SJ_FairyLand_Main";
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
   }
}

