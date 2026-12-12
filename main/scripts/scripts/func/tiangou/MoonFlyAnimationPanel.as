package func.tiangou
{
   import flash.geom.Point;
   import func.hunterCard.HunterCardControl;
   import net.protocol.goods.Send;
   import utils.baseAnimation.AnimationFactory;
   import utils.baseAnimation.AnimationFlowContainer;
   import utils.baseAnimation.flow.AnimationFlowItem;
   
   public class MoonFlyAnimationPanel extends PreStoryPanel
   {
      
      public function MoonFlyAnimationPanel()
      {
         super();
         m_storyId = 0;
      }
      
      override protected function initialize() : void
      {
         if(initialized)
         {
            return;
         }
         this.m_barType = 2;
         m_layer = 8;
         tabEnabled = false;
         this.addResourceArr(["MoonFly"]);
      }
      
      override protected function initName() : void
      {
      }
      
      override protected function start() : void
      {
         var _loc1_:AnimationFlowContainer = null;
         var _loc4_:AnimationFlowItem = null;
         var _loc2_:AnimationFlowItem = null;
         var _loc3_:PatYujiAnimation = null;
         var _loc5_:AnimationFlowItem = null;
         if(this.m_loadCompleted)
         {
            _loc1_ = new AnimationFlowContainer();
            _loc4_ = AnimationFactory.getMcAnimation("Fla_MoonBeginUp_Mc",new Point(0,0),this);
            _loc2_ = new AnimationFlowItem();
            _loc3_ = new PatYujiAnimation(this);
            _loc2_.setAnimation(_loc3_);
            _loc5_ = AnimationFactory.getMcAnimation("Fla_MoonUp_Mc",new Point(0,0),this);
            _loc1_.addFlow(0,_loc4_);
            _loc1_.addFlow(1,_loc2_);
            _loc1_.addFlow(2,_loc5_);
            _loc1_.start();
            _loc1_.addEventListener("COMPLETE",onComplete);
         }
      }
      
      override protected function allComplete() : void
      {
         this.hide();
         Send.useRenew(HunterCardControl.getInstance().itemIndex);
      }
   }
}

