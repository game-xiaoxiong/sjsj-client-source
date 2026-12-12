package func.kingdom.animation
{
   import flash.display.MovieClip;
   import wx.core.UIComponent;
   
   public class AnimationItem extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_soulId:int;
      
      private var m_kingdonSoulAnimation:KingdomSoulAnimation;
      
      private var m_soulNormalAttack:Array;
      
      public function AnimationItem(param1:MovieClip, param2:int)
      {
         super();
         this.m_content = param1;
         this.m_soulId = param2;
         this.m_soulNormalAttack = [];
         this.initAnimation();
         this.m_content.addChild(m_kingdonSoulAnimation);
      }
      
      private function getNormalAttackSkillId() : Array
      {
         var _loc1_:Array = [];
         _loc1_[0] = (this.m_soulId % 1000 + 1000) * 10000 + 101;
         _loc1_[1] = ((this.m_soulId % 1000 + 1000) * 10000 + 101) * 10 + 2;
         _loc1_[2] = ((this.m_soulId % 1000 + 1000) * 10000 + 101) * 10 + 3;
         _loc1_[3] = ((this.m_soulId % 1000 + 1000) * 10000 + 101) * 10 + 4;
         return _loc1_;
      }
      
      private function initAnimation() : void
      {
         var _loc1_:Vector.<SkillItems> = undefined;
         this.m_soulNormalAttack = getNormalAttackSkillId();
         _loc1_ = new Vector.<SkillItems>();
         _loc1_.push(new SkillItems(2,1,100,1));
         _loc1_.push(new SkillItems(4,m_soulNormalAttack[0],400,1));
         _loc1_.push(new SkillItems(4,m_soulNormalAttack[1],400,1));
         _loc1_.push(new SkillItems(4,m_soulNormalAttack[2],400,1));
         _loc1_.push(new SkillItems(1,m_soulNormalAttack[3],0,1));
         _loc1_.push(new SkillItems(2,1,100,-1));
         _loc1_.push(new SkillItems(4,m_soulNormalAttack[0],400,-1));
         _loc1_.push(new SkillItems(4,m_soulNormalAttack[1],400,-1));
         _loc1_.push(new SkillItems(4,m_soulNormalAttack[2],400,-1));
         _loc1_.push(new SkillItems(1,m_soulNormalAttack[3],0,-1));
         this.m_kingdonSoulAnimation = new KingdomSoulAnimation(this.m_soulId,_loc1_);
      }
      
      override public function show() : void
      {
         super.show();
         this.m_kingdonSoulAnimation.start();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.m_kingdonSoulAnimation.end();
      }
   }
}

