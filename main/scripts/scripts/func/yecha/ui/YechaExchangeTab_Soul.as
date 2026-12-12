package func.yecha.ui
{
   import control.JumpToModuleControl;
   import control.gp.GPControl;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.yecha.YechaControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class YechaExchangeTab_Soul extends CommonSubUI
   {
      
      private var m_btnHuntSoul:SimpleButton;
      
      private var m_btnOpenGP:SimpleButton;
      
      private var m_txtGPNum:F_label;
      
      private var m_rewardItemVec:Vector.<YechaGPRewardItem>;
      
      public function YechaExchangeTab_Soul(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnHuntSoul = m_content["fla_btnHuntSoul"];
         m_btnOpenGP = m_content["fla_btnOpenGP"];
         m_txtGPNum = new F_label(m_content["fla_txtGPMonth"]);
         m_rewardItemVec = new Vector.<YechaGPRewardItem>();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_rewardItemVec.push(new YechaGPRewardItem(m_content["fla_mcReward" + _loc1_],m_parentPanel,_loc1_));
            _loc1_++;
         }
         m_btnHuntSoul.addEventListener("click",onHuntSoulClick);
         m_btnOpenGP.addEventListener("click",onGPClick);
      }
      
      private function onGPClick(param1:MouseEvent) : void
      {
         GPControl.getInstance().openQuickPayPanel();
      }
      
      private function onHuntSoulClick(param1:MouseEvent) : void
      {
         JumpToModuleControl.jumpToHunterSoul(10055);
      }
      
      override public function abs_update() : void
      {
         var _loc1_:int = 0;
         super.abs_update();
         _loc1_ = 0;
         while(_loc1_ < m_rewardItemVec.length)
         {
            m_rewardItemVec[_loc1_].abs_update();
            _loc1_++;
         }
         m_txtGPNum.text = YechaControl.getInstance().funcData.gpMonth.toString();
      }
   }
}

