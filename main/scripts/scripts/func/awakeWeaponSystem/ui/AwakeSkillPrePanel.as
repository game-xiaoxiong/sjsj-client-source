package func.awakeWeaponSystem.ui
{
   import control.data.DataSkillControl;
   import debuge.SoulSkillAnimationController;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.newGuide.panel.GuideSoulSkillAnimation;
   import ui.story.NewStoryModule;
   
   public class AwakeSkillPrePanel extends CommonWindow
   {
      
      private var m_mcContainer:MovieClip;
      
      private var m_guideSoulSkillAnimation:GuideSoulSkillAnimation;
      
      private var m_btnReplay:SimpleButton;
      
      private var m_isFirst:Boolean = true;
      
      public function AwakeSkillPrePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcContainer = m_mainView["fla_mcContainer"];
         m_btnReplay = m_mainView["fla_btnReplay"];
         m_btnReplay.addEventListener("click",onReplayClick);
      }
      
      private function onReplayClick(param1:MouseEvent = null) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         if(m_guideSoulSkillAnimation && (m_guideSoulSkillAnimation.checkFinish() || m_isFirst))
         {
            _loc2_ = DataSkillControl.getInstance().getAwakeSkillObjBySkillId(20210601);
            if(_loc2_)
            {
               _loc3_ = String(_loc2_.MovieName);
               _loc4_ = String(_loc2_.postion).split(/,/);
               NewStoryModule.getInstance().onPlayStoryMovie(_loc3_,null,false,_loc4_[0],_loc4_[1],2);
            }
            m_guideSoulSkillAnimation.end();
            m_guideSoulSkillAnimation.resetPlayerData();
            m_guideSoulSkillAnimation.start();
            m_isFirst = false;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeaponSystemPrePanel";
         mainViewClass = "WeaponSystemPrePanel_Mainview_Mc";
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
         playMovie();
      }
      
      private function playMovie() : void
      {
         if(m_guideSoulSkillAnimation)
         {
            m_guideSoulSkillAnimation.resetPlayerData();
         }
         else
         {
            m_guideSoulSkillAnimation = SoulSkillAnimationController.instance.getSoulSkillAnimation(10045,20210601,0,1);
            m_guideSoulSkillAnimation.resetPlayerData();
            m_guideSoulSkillAnimation.addPoorMonster();
            m_mcContainer.addChild(m_guideSoulSkillAnimation);
         }
         onReplayClick();
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         m_guideSoulSkillAnimation.end();
         m_isFirst = true;
      }
   }
}

