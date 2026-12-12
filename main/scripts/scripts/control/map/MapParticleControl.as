package control.map
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.particle.DataEmitter;
   import control.particle.EmitterLine;
   import control.particle.EmitterPoint;
   import control.particle.IEmitterParticle;
   import data.map.MapData;
   import flash.events.EventDispatcher;
   
   public final class MapParticleControl extends EventDispatcher implements ITween
   {
      
      private static var g_instance:MapParticleControl;
      
      private var m_emitters:Array;
      
      public function MapParticleControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
         init();
      }
      
      public static function getInstance() : MapParticleControl
      {
         if(g_instance == null)
         {
            g_instance = new MapParticleControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_emitters = [];
         TweenControl.getInstance().addTween(this);
      }
      
      public function switchMap(param1:MapData) : void
      {
         var _loc2_:DataEmitter = null;
         for each(_loc2_ in param1.particles)
         {
            m_emitters.push(getEmitter(_loc2_,param1.width,param1.height));
         }
         preRefresh(4000);
      }
      
      private function preRefresh(param1:int) : void
      {
         var _loc2_:int = param1 / 40;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            refresh(40);
            _loc3_++;
         }
      }
      
      private function getEmitter(param1:DataEmitter, param2:int, param3:int) : IEmitterParticle
      {
         var _loc4_:IEmitterParticle = null;
         if(param1.type == 1)
         {
            _loc4_ = new EmitterPoint();
         }
         else
         {
            _loc4_ = new EmitterLine();
         }
         _loc4_.reset(param1,Global.g_SceneManager.m_layer_particle,param2,param3);
         _loc4_.x = param1.x;
         _loc4_.y = param1.y;
         return _loc4_;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:IEmitterParticle = null;
         param1 = 40;
         for each(_loc2_ in m_emitters)
         {
            _loc2_.refresh(param1);
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:IEmitterParticle = null;
         for each(_loc1_ in m_emitters)
         {
            _loc1_.destroy();
         }
         m_emitters.length = 0;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

