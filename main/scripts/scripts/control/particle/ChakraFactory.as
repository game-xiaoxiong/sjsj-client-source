package control.particle
{
   import cfg.Global;
   import control.TweenControl;
   import flash.geom.Point;
   import render.IRenderItem;
   import render.sceneEffect.Chakra;
   
   public class ChakraFactory
   {
      
      private static var g_instance:ChakraFactory;
      
      private var m_recycleArray:Array;
      
      public function ChakraFactory()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : ChakraFactory
      {
         if(g_instance == null)
         {
            g_instance = new ChakraFactory();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_recycleArray = [];
      }
      
      public function popUpChakra(param1:IRenderItem, param2:IRenderItem) : void
      {
         var _loc5_:Chakra = null;
         if(!param1 || !param2)
         {
            return;
         }
         if(m_recycleArray.length > 1)
         {
            _loc5_ = m_recycleArray.shift();
         }
         else
         {
            _loc5_ = new Chakra(param1,param2);
         }
         var _loc3_:Array = getP1AndP2(param1,param2);
         var _loc6_:Array = [new Point(param1.x,param1.y - param1.self.height / 3),_loc3_[0],_loc3_[1],new Point(param2.x,param2.y - param2.self.height / 3)];
         var _loc4_:Array = computeBezier(_loc6_,30);
         _loc5_.reset(_loc4_,param2);
         TweenControl.getInstance().addTween(_loc5_);
         Global.g_SceneManager.addChildToScene(_loc5_,3);
      }
      
      public function recycle(param1:Chakra) : void
      {
         param1.visible = false;
         TweenControl.getInstance().removeTween(param1);
         Global.g_SceneManager.removeChildFromScene(param1,3);
         m_recycleArray.push(param1);
      }
      
      private function getP1AndP2(param1:IRenderItem, param2:IRenderItem) : Array
      {
         var _loc6_:int = param2.x - param1.x;
         var _loc5_:int = _loc6_ > 0 ? 1 : -1;
         var _loc3_:Point = new Point();
         var _loc4_:Point = new Point();
         _loc3_.x = param1.x + 1 * Math.abs(_loc6_) / 3 * _loc5_;
         _loc3_.y = param1.y - param1.self.height / 3 + Math.random() * (Math.random() > 0.5 ? 1 : -1) * 150;
         _loc4_.x = param1.x + 2 * Math.abs(_loc6_) / 3 * _loc5_;
         _loc4_.y = param1.y - param1.self.height / 3 + Math.random() * (Math.random() > 0.5 ? 1 : -1) * 200;
         return [_loc3_,_loc4_];
      }
      
      private function computeBezier(param1:Array, param2:int) : Array
      {
         var _loc5_:int = 0;
         var _loc3_:Number = 1 / (param2 - 1);
         var _loc4_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            _loc4_.push(pointOnCubicBezier(param1,_loc5_ * _loc3_));
            _loc5_++;
         }
         return _loc4_;
      }
      
      private function pointOnCubicBezier(param1:Array, param2:Number) : Point
      {
         var _loc8_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc3_:Point = new Point();
         _loc5_ = 3 * (param1[1].x - param1[0].x);
         _loc6_ = 3 * (param1[2].x - param1[1].x) - _loc5_;
         _loc8_ = param1[3].x - param1[0].x - _loc5_ - _loc6_;
         _loc7_ = 3 * (param1[1].y - param1[0].y);
         _loc9_ = 3 * (param1[2].y - param1[1].y) - _loc7_;
         _loc10_ = param1[3].y - param1[0].y - _loc7_ - _loc9_;
         _loc11_ = param2 * param2;
         _loc4_ = _loc11_ * param2;
         _loc3_.x = _loc8_ * _loc4_ + _loc6_ * _loc11_ + _loc5_ * param2 + param1[0].x;
         _loc3_.y = _loc10_ * _loc4_ + _loc9_ * _loc11_ + _loc7_ * param2 + param1[0].y;
         return _loc3_;
      }
      
      public function popUpChakraToPet(param1:IRenderItem, param2:IRenderItem) : void
      {
         var _loc5_:Chakra = null;
         if(!param1 || !param2)
         {
            return;
         }
         if(m_recycleArray.length > 1)
         {
            _loc5_ = m_recycleArray.shift();
         }
         else
         {
            _loc5_ = new Chakra(param1,param2);
         }
         var _loc3_:Array = getP1AndP2(param1,param2);
         var _loc6_:Array = [new Point(param1.x,param1.y - param1.self.height / 3),_loc3_[0],_loc3_[1],new Point(param2.x,param2.y - param2.self.height / 3)];
         var _loc4_:Array = computeBezier(_loc6_,30);
         _loc5_.reset(_loc4_,param2);
         TweenControl.getInstance().addTween(_loc5_);
         Global.g_SceneManager.addChildToScene(_loc5_,3);
      }
   }
}

