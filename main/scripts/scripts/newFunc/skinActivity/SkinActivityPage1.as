package newFunc.skinActivity
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import debuge.SoulSkillAnimationController;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   
   public class SkinActivityPage1
   {
      
      private var m_content:MovieClip;
      
      private var m_btnCost:F_button;
      
      private var m_mcContainer:MovieClip;
      
      private var m_mcContainer1:MovieClip;
      
      private var m_mallData:SkinActivityData;
      
      private var m_mallData1:SkinActivityData;
      
      public function SkinActivityPage1(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         m_btnCost = new F_button(m_content["fla_btnBuy"] as SimpleButton);
         m_btnCost.addEventListener("click",onClick);
         var _loc2_:MovieClip = m_content["fla_mcContainer"];
         m_mcContainer = _loc2_["fla_mcContainer"];
         m_mcContainer.x += 70;
         var _loc1_:MovieClip = m_content["fla_mcContainer1"];
         m_mcContainer1 = _loc1_["fla_mcContainer1"];
         m_mcContainer1.scaleX = -1;
         m_mcContainer1.x += 200;
         m_mcContainer1.y += 8;
         m_mcContainer1.visible = false;
         m_mallData = SkinActivityControl.getInstance().getCFGById(1);
         m_mallData1 = SkinActivityControl.getInstance().getCFGById(2);
         m_mallData_libao = SkinActivityControl.getInstance().getCFGById(1);
         resetSkillAnimation();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:MallData = MallDataControl.getInstance().getMallDataByIndex(m_mallData_libao.mallIdActivity);
         ShopControl.getInstance().checkAndOpenBuyWindow(_loc2_);
      }
      
      private function resetSkillAnimation() : void
      {
         m_guideSoulSkillAnimation = SoulSkillAnimationController.instance.getSoulSkillAnimation(m_mallData.soulId,m_mallData.skillId,0,0,0,m_mallData.suitId);
         m_guideSoulSkillAnimation.resetPlayerData();
         m_mcContainer.addChild(m_guideSoulSkillAnimation);
         m_guideSoulSkillAnimation.onStand();
         m_guideSoulSkillAnimation1 = SoulSkillAnimationController.instance.getSoulSkillAnimation(m_mallData1.soulId,m_mallData1.skillId,0,0,0,m_mallData1.suitId);
         m_guideSoulSkillAnimation1.resetPlayerData();
         m_mcContainer1.addChild(m_guideSoulSkillAnimation1);
         m_guideSoulSkillAnimation1.onStand();
      }
   }
}

