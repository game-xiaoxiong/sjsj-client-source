package func.shootGame.ui
{
   import data.soul.SoulModel;
   import data.soul.SoulSkinData;
   import data.soul.SoulSlotData;
   import debuge.SoulSkillAnimationController;
   import flash.display.MovieClip;
   import func.soulSkin.SoulSkinModule;
   import ui.newGuide.panel.GuideSoulSkillAnimation;
   
   public class ShootGamePrieview
   {
      
      private var m_content:MovieClip;
      
      private var m_container:MovieClip;
      
      private var m_mcContainer:MovieClip;
      
      private var m_mcFootContainer:MovieClip;
      
      private var m_guideSoulSkillAnimation:GuideSoulSkillAnimation;
      
      private var nowPoint:int;
      
      private var _skinList:Array = null;
      
      public function ShootGamePrieview(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc2_:SoulSkinData = null;
         var _loc3_:Array = null;
         m_container = m_content["fla_preContainer"];
         m_mcContainer = m_container["fla_mcContainer"];
         m_mcFootContainer = m_container["fla_mcFootContainer"];
         nowPoint = m_mcContainer.x;
         var _loc1_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         _loc2_ = SoulSkinModule.getInstance().getSoulSkinByItem(_loc1_.ball.soulSkinItem);
         if(!_loc2_)
         {
            _loc3_ = SoulSkinModule.getInstance().soulSkinList(_loc1_);
            _loc2_ = _loc3_[0];
         }
         m_guideSoulSkillAnimation = SoulSkillAnimationController.instance.getSoulSkillAnimation(_loc2_.soulId,20210601,0,0,0,_loc2_.suitId);
         m_guideSoulSkillAnimation.resetPlayerData();
         m_mcContainer.addChild(m_guideSoulSkillAnimation);
         m_guideSoulSkillAnimation.onStand();
      }
      
      public function update() : void
      {
      }
      
      public function previewSoulWater(param1:int, param2:int) : void
      {
         m_guideSoulSkillAnimation.onSoulWater(param1,param2);
      }
      
      private function cleanAnimation() : void
      {
         m_guideSoulSkillAnimation.clear();
         m_guideSoulSkillAnimation.removeMonster();
         m_guideSoulSkillAnimation.onWalk();
      }
   }
}

