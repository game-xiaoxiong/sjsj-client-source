package utils.baseAnimation
{
   import cfg.Global;
   import control.AbsSceneManager;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import utils.baseAnimation.animation.AnimationItem;
   import utils.baseAnimation.animationItem.IAnimation;
   import utils.baseAnimation.animationItem.McAnimation;
   import utils.baseAnimation.animationItem.McMoveAnimation;
   import utils.baseAnimation.flow.AnimationFlowItem;
   import utils.baseAnimation.flow.IFlow;
   import utils.baseAnimation.move.IMove;
   import utils.baseAnimation.move.MoveInfo;
   import utils.baseAnimation.move.SimpleFunctionMove;
   
   public class AnimationFactory
   {
      
      public function AnimationFactory()
      {
         super();
      }
      
      public static function AddAnimationToScene() : void
      {
         var _loc4_:AnimationFlowItem = null;
         var _loc5_:IMove = null;
         var _loc6_:IAnimation = null;
         var _loc1_:Array = [];
         var _loc2_:Array = ["SJ_NewChakra_Green","SJ_NewChakra_Red","SJ_NewChakra_Yellow"];
         var _loc3_:int = 0;
         while(_loc3_ < 3)
         {
            _loc4_ = new AnimationFlowItem();
            _loc5_ = new SimpleFunctionMove(moveCaculate);
            _loc6_ = new McMoveAnimation(Global.g_SceneManager.getLayer(AbsSceneManager.LAYER_ALERT),_loc5_,_loc2_[_loc3_]);
            _loc4_.setAnimation(_loc6_);
            _loc1_[_loc3_] = _loc4_;
            if(Boolean(_loc1_[_loc3_ - 1]))
            {
               _loc4_.addNextFlowCondition(-1,_loc1_[_loc3_ - 1]);
            }
            _loc3_++;
         }
         (_loc1_[2] as AnimationFlowItem).start();
      }
      
      private static function moveCaculate(param1:int) : MoveInfo
      {
         var _loc2_:MoveInfo = new MoveInfo();
         if(param1 >= 5000)
         {
            param1 = 5000;
            _loc2_.isComplete = true;
         }
         _loc2_.x = param1 / 5;
         _loc2_.y = 100 + param1 / 15;
         return _loc2_;
      }
      
      public static function getMcAnimation(param1:String, param2:Point, param3:DisplayObjectContainer) : AnimationFlowItem
      {
         var _loc4_:AnimationFlowItem = new AnimationFlowItem();
         var _loc5_:IAnimation = new McAnimation(param3,param1,param2);
         _loc4_.setAnimation(_loc5_);
         return _loc4_;
      }
      
      public static function getMcAnimationWithChange(param1:String, param2:Point, param3:DisplayObjectContainer, param4:String, param5:String) : AnimationFlowItem
      {
         var _loc6_:AnimationFlowItem = new AnimationFlowItem();
         var _loc7_:IAnimation = new McAnimation(param3,param1,param2);
         (_loc7_ as McAnimation).addChange(param4,param5);
         _loc6_.setAnimation(_loc7_);
         return _loc6_;
      }
      
      public static function getMcMoveAnimation(param1:String, param2:Function, param3:DisplayObjectContainer, param4:Object = null) : AnimationFlowItem
      {
         var _loc5_:AnimationFlowItem = new AnimationFlowItem();
         var _loc6_:IMove = new SimpleFunctionMove(param2,param4);
         var _loc7_:IAnimation = new McMoveAnimation(param3,_loc6_,param1);
         _loc5_.setAnimation(_loc7_);
         return _loc5_;
      }
      
      public static function getAnimationByParam(param1:*) : IFlow
      {
         var _loc2_:Array = null;
         var _loc3_:AnimationFlowContainer = null;
         var _loc4_:int = 0;
         var _loc5_:IFlow = null;
         if(!param1)
         {
            return null;
         }
         if(param1 is Array)
         {
            _loc2_ = param1 as Array;
            _loc3_ = new AnimationFlowContainer();
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc5_ = getAnimationByParam(_loc2_[_loc4_]);
               if(_loc5_ is IFlowContainer)
               {
                  _loc3_.addFlow(_loc4_,_loc5_);
               }
               else
               {
                  _loc3_.addFlow(0,_loc5_);
               }
               _loc4_++;
            }
            return _loc3_;
         }
         if(param1 is AnimationItem)
         {
            return (param1 as AnimationItem).getAnimationItem();
         }
         return null;
      }
   }
}

