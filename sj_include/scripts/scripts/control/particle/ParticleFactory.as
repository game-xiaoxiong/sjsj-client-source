package control.particle
{
   import cfg.Global;
   import flash.display.Bitmap;
   
   public class ParticleFactory
   {
      
      private static var g_instance:ParticleFactory;
      
      private var recycleArray:Array;
      
      private var randomImgHolder:IRandomImgHolder;
      
      public function ParticleFactory()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : ParticleFactory
      {
         if(g_instance == null)
         {
            g_instance = new ParticleFactory();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.randomImgHolder = Global.g_ResourcesManager;
         this.recycleArray = new Array();
      }
      
      public function getParticle(param1:DataEmitter) : IParticle
      {
         var _loc2_:IParticle = null;
         if(this.recycleArray.length > 0)
         {
            _loc2_ = this.recycleArray.pop();
            (_loc2_ as Bitmap).bitmapData = this.randomImgHolder.getRandomImg(param1);
         }
         else
         {
            _loc2_ = new ParticleBitmap(this.randomImgHolder.getRandomImg(param1));
         }
         return _loc2_;
      }
      
      public function recycle(param1:Array) : void
      {
         var _loc2_:IParticle = null;
         for each(_loc2_ in param1)
         {
            _loc2_.visible = false;
         }
         this.recycleArray = this.recycleArray.concat(param1);
      }
   }
}

