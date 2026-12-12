package control.data
{
   import cfg.Global;
   import control.particle.DataEmitter;
   
   public final class DataParticleControl
   {
      
      private static var g_instance:DataParticleControl;
      
      public function DataParticleControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : DataParticleControl
      {
         if(g_instance == null)
         {
            g_instance = new DataParticleControl();
         }
         return g_instance;
      }
      
      public function getEmitterDataById(param1:int) : DataEmitter
      {
         var _loc2_:XML = null;
         var _loc3_:XML = null;
         var _loc4_:DataEmitter = null;
         _loc2_ = Global.g_ResourcesManager.getResXML("particleEmitter");
         _loc3_ = _loc2_.children().(@id == param1)[0];
         _loc4_ = new DataEmitter();
         _loc4_.type = _loc3_.@type;
         _loc4_.direction = _loc3_.@direction;
         _loc4_.spread = _loc3_.@spread;
         _loc4_.lineWidth = _loc3_.@lineWidth;
         _loc4_.lineAngle = _loc3_.@lineAngle;
         _loc4_.speed = _loc3_.@speed;
         _loc4_.speedRand = _loc3_.@speedRand;
         _loc4_.rate = _loc3_.@rate;
         _loc4_.lifeSpan = _loc3_.@lifeSpan;
         _loc4_.lifeRand = _loc3_.@lifeRand;
         _loc4_.gravity = _loc3_.@gravity;
         _loc4_.gravityDirection = _loc3_.@gravityDirection;
         _loc4_.imageName = _loc3_.@imageName;
         _loc4_.imageArray = _loc3_.@imageArray;
         _loc4_.images = generateImageArray(_loc4_.imageName,_loc4_.imageArray);
         return _loc4_;
      }
      
      private function generateImageArray(param1:String, param2:String) : Array
      {
         var _loc3_:Array = [];
         var _loc5_:Array = param2.split(",");
         var _loc4_:int = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc3_.push(param1 + _loc5_[_loc4_]);
            _loc4_++;
         }
         return _loc3_;
      }
   }
}

