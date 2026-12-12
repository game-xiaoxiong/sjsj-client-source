package ui.mainUI.tigerTreasureBox.ui
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import ui.mainUI.tigerTreasureBox.TigerMachineModule;
   import uiComponent.grid.F_absGrid;
   import utils.baseAnimation.AnimationFactory;
   import utils.baseAnimation.AnimationFlowContainer;
   import utils.baseAnimation.flow.AnimationFlowItem;
   import utils.baseAnimation.flow.FunctionFlowItem;
   import utils.baseAnimation.flow.IFlow;
   import utils.baseAnimation.move.MoveInfo;
   
   public class StarFlyAnimationMaker
   {
      
      public static var g_avatarVec:Vector.<MovieClip>;
      
      public static var g_starVec:Vector.<MovieClip>;
      
      public static var g_rewardVec:Vector.<F_absGrid>;
      
      public function StarFlyAnimationMaker()
      {
         super();
      }
      
      public static function makeStarAnimation(param1:int, param2:int) : AnimationFlowContainer
      {
         var _startAvatar:int = param1;
         var _starIndex:int = param2;
         var _showStar:* = function():void
         {
            _star.gotoAndStop(2);
         };
         var _avatar:MovieClip = g_avatarVec[_startAvatar];
         var _star:MovieClip = g_starVec[_starIndex];
         var _startPoint:Point = _avatar.localToGlobal(new Point(30,30));
         var _endPoint:Point = _star.localToGlobal(new Point(18,18));
         var _container:AnimationFlowContainer = getFlyAnimation(_startPoint,_endPoint,1);
         var _funFlow:FunctionFlowItem = new FunctionFlowItem();
         _funFlow.pushFunction(_showStar);
         _container.addFlow(2,_funFlow);
         _star.gotoAndStop(1);
         return _container;
      }
      
      public static function getFlyAnimation(param1:Point, param2:Point, param3:int) : AnimationFlowContainer
      {
         var _loc7_:Function = null;
         var _loc4_:AnimationFlowContainer = new AnimationFlowContainer();
         var _loc8_:DisplayObjectContainer = Global.g_SceneManager.getLayer(9);
         var _loc6_:IFlow = AnimationFactory.getMcAnimation("NewInterface_LightAppear_Mc",param1,_loc8_);
         _loc4_.addFlow(0,_loc6_);
         if(param3 == 1)
         {
            _loc7_ = caculateLightPosition;
         }
         else
         {
            _loc7_ = caculateLightPosition2;
         }
         var _loc9_:AnimationFlowItem = AnimationFactory.getMcMoveAnimation("NewInterface_LightFly_Mc",_loc7_,_loc8_,[param1,param2]);
         _loc4_.addFlow(1,_loc9_);
         var _loc5_:AnimationFlowItem = AnimationFactory.getMcAnimation("NewInterface_LightBlast_Mc",param2,_loc8_);
         _loc4_.addFlow(2,_loc5_);
         return _loc4_;
      }
      
      public static function makeRewardAnimation(param1:int, param2:Array) : AnimationFlowContainer
      {
         var _loc10_:AnimationFlowItem = null;
         var _loc3_:AnimationFlowContainer = new AnimationFlowContainer();
         for each(var _loc6_:int in param2)
         {
            _loc10_ = makeOneRewardAnimation(param1,_loc6_);
            _loc3_.addFlow(0,_loc10_);
         }
         var _loc4_:F_absGrid = g_rewardVec[param1];
         var _loc9_:Point = _loc4_.getSelf().localToGlobal(new Point(20,20));
         var _loc5_:DisplayObjectContainer = Global.g_SceneManager.getLayer(9);
         var _loc7_:AnimationFlowItem = AnimationFactory.getMcAnimation("NewInterface_GridLight_Mc",_loc9_,_loc5_);
         _loc3_.addFlow(1,_loc7_);
         var _loc8_:FunctionFlowItem = new FunctionFlowItem();
         _loc8_.pushFunction(TigerMachineModule.getInstance().showRewardItem);
         _loc7_.addNextFlowCondition(-1,_loc8_);
         return _loc3_;
      }
      
      private static function makeOneRewardAnimation(param1:int, param2:int) : AnimationFlowItem
      {
         var _loc6_:MovieClip = g_avatarVec[param2];
         var _loc4_:F_absGrid = g_rewardVec[param1];
         var _loc5_:Point = _loc6_.localToGlobal(new Point(30,30));
         var _loc7_:Point = _loc4_.getSelf().localToGlobal(new Point(20,20));
         var _loc3_:AnimationFlowContainer = getFlyAnimation(_loc5_,_loc7_,2);
         return _loc3_ as AnimationFlowItem;
      }
      
      private static function caculateLightPosition(param1:int, param2:Array) : MoveInfo
      {
         var _loc6_:Point = param2[0];
         var _loc7_:Point = param2[1];
         var _loc4_:MoveInfo = new MoveInfo();
         var _loc3_:Point = _loc7_.subtract(_loc6_);
         var _loc5_:Number = _loc3_.length;
         var _loc8_:Number = 0.1 * param1 + 0.005 * param1 * param1;
         if(_loc5_ <= _loc8_)
         {
            _loc4_.isComplete = true;
            _loc8_ = _loc5_;
         }
         _loc3_.normalize(_loc8_);
         var _loc9_:Point = _loc6_.add(_loc3_);
         _loc4_.x = _loc9_.x;
         _loc4_.y = _loc9_.y;
         return _loc4_;
      }
      
      private static function caculateLightPosition2(param1:int, param2:Array) : MoveInfo
      {
         var _loc6_:Point = param2[0];
         var _loc7_:Point = param2[1];
         var _loc4_:MoveInfo = new MoveInfo();
         var _loc3_:Point = _loc7_.subtract(_loc6_);
         var _loc5_:Number = _loc3_.length;
         var _loc8_:Number = 0.2 * param1 + 0.002 * param1 * param1;
         if(_loc5_ <= _loc8_)
         {
            _loc4_.isComplete = true;
            _loc8_ = _loc5_;
         }
         _loc3_.normalize(_loc8_);
         var _loc9_:Point = _loc6_.add(_loc3_);
         _loc4_.x = _loc9_.x;
         _loc4_.y = _loc9_.y;
         return _loc4_;
      }
   }
}

