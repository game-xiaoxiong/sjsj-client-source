package utils.baseAnimation.animation
{
   import cfg.Global;
   import control.AbsSceneManager;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.geom.Point;
   import utils.baseAnimation.animationItem.BitmapMoveAnimation;
   import utils.baseAnimation.animationItem.McAnimation;
   import utils.baseAnimation.animationItem.McMoveAnimation;
   import utils.baseAnimation.flow.AnimationFlowItem;
   import utils.baseAnimation.flow.FunctionFlowItem;
   import utils.baseAnimation.flow.IFlow;
   import utils.baseAnimation.move.MoveInfo;
   import utils.baseAnimation.move.SimpleFunctionMove;
   
   public class AnimationItem
   {
      
      public static const PIC_MOVE:int = 1;
      
      public static const MC_MOVE:int = 2;
      
      public static const MC_PLAY:int = 3;
      
      public static const ICON_JUMP:int = 4;
      
      public static const CALLBACK:int = 5;
      
      public static const ICON_MOVE:int = 6;
      
      private var m_type:int;
      
      private var m_param:Array;
      
      private var m_startPoint:Point;
      
      private var m_endPoint:Point;
      
      public function AnimationItem(param1:int, param2:Array, param3:Point = null, param4:Point = null)
      {
         super();
         this.m_type = param1;
         this.m_param = param2;
         this.m_startPoint = param3;
         this.m_endPoint = param4;
      }
      
      private static function moveFunction(param1:int, param2:Array) : MoveInfo
      {
         var _loc10_:Point = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Point = null;
         var _loc3_:Point = param2[0];
         var _loc4_:Point = param2[1];
         var _loc5_:int = int(param2[2]);
         var _loc6_:int = int(param2[3]);
         var _loc7_:int = int(param2[4]);
         var _loc8_:int = int(param2[5]);
         var _loc9_:MoveInfo = new MoveInfo();
         param1 -= _loc6_;
         if(param1 <= 0)
         {
            _loc9_.x = _loc3_.x;
            _loc9_.y = _loc3_.y;
         }
         else
         {
            _loc10_ = _loc4_.subtract(_loc3_);
            _loc11_ = _loc10_.length;
            _loc12_ = _loc11_ * param1 / _loc7_;
            if(_loc11_ <= _loc12_)
            {
               _loc9_.isComplete = true;
               _loc12_ = _loc11_;
            }
            _loc10_.normalize(_loc12_);
            _loc13_ = _loc3_.add(_loc10_);
            _loc9_.x = _loc13_.x;
            _loc9_.y = _loc13_.y;
         }
         return _loc9_;
      }
      
      public function getAnimationItem() : IFlow
      {
         var _loc1_:IFlow = null;
         switch(this.m_type)
         {
            case PIC_MOVE:
               _loc1_ = this.getPicMove();
               break;
            case MC_MOVE:
               _loc1_ = this.getMcMove();
               break;
            case MC_PLAY:
               _loc1_ = this.getMcPlay();
               break;
            case ICON_JUMP:
               _loc1_ = this.getIconJump();
               break;
            case CALLBACK:
               _loc1_ = this.getCallBack();
               break;
            case ICON_MOVE:
               _loc1_ = this.getIconMove();
         }
         return _loc1_;
      }
      
      private function getPicMove() : IFlow
      {
         var _loc1_:AnimationFlowItem = new AnimationFlowItem();
         var _loc2_:SimpleFunctionMove = new SimpleFunctionMove(moveFunction,[this.m_startPoint,this.m_endPoint,this.m_param[1],this.m_param[2],this.m_param[3],this.m_param[4]]);
         _loc1_.setAnimation(new BitmapMoveAnimation(Global.g_SceneManager.getLayer(AbsSceneManager.LAYER_ALERT),_loc2_,this.m_param[0]));
         return _loc1_;
      }
      
      private function getMcMove() : IFlow
      {
         var _loc1_:AnimationFlowItem = new AnimationFlowItem();
         var _loc2_:SimpleFunctionMove = new SimpleFunctionMove(moveFunction,[this.m_startPoint,this.m_endPoint,this.m_param[1],this.m_param[2],this.m_param[3],this.m_param[4]]);
         _loc1_.setAnimation(new McMoveAnimation(Global.g_SceneManager.getLayer(AbsSceneManager.LAYER_ALERT),_loc2_,this.m_param[0]));
         return _loc1_;
      }
      
      private function getMcPlay() : IFlow
      {
         var _loc1_:AnimationFlowItem = new AnimationFlowItem();
         _loc1_.setAnimation(new McAnimation(Global.g_SceneManager.getLayer(AbsSceneManager.LAYER_ALERT),this.m_param[0],this.m_startPoint));
         return _loc1_;
      }
      
      private function getIconJump() : IFlow
      {
         var _loc1_:FunctionFlowItem = new FunctionFlowItem();
         _loc1_.pushFunction(this.iconJumpFunction);
         return _loc1_;
      }
      
      private function getCallBack() : IFlow
      {
         var _loc1_:FunctionFlowItem = new FunctionFlowItem();
         _loc1_.pushFunction(this.m_param[0]);
         return _loc1_;
      }
      
      private function iconJumpFunction() : void
      {
         var _loc1_:Function = this.m_param[0] as Function;
         if(_loc1_ != null)
         {
            _loc1_(this.m_param[1],this.m_param[2],this.m_startPoint,this.m_param[3]);
         }
      }
      
      private function getIconMove() : IFlow
      {
         var _loc2_:AnimationFlowItem = null;
         var _loc3_:SimpleFunctionMove = null;
         var _loc1_:PropBaseData = GameData.g_propList.getProp(this.m_param[0]);
         if(Boolean(_loc1_))
         {
            _loc2_ = new AnimationFlowItem();
            _loc3_ = new SimpleFunctionMove(moveFunction,[this.m_startPoint,this.m_endPoint,this.m_param[1],this.m_param[2],this.m_param[3],this.m_param[4]]);
            _loc2_.setAnimation(new BitmapMoveAnimation(Global.g_SceneManager.getLayer(AbsSceneManager.LAYER_ALERT),_loc3_,_loc1_.icon));
         }
         return _loc2_;
      }
   }
}

