package ui.newTower.ui
{
   import flash.display.MovieClip;
   
   public class NewTowerShadow
   {
      
      private var m_mcBigLayerVec:Vector.<MovieClip>;
      
      public function NewTowerShadow()
      {
         super();
         m_mcBigLayerVec = new Vector.<MovieClip>();
      }
      
      public function pushBigLayer(param1:MovieClip) : void
      {
         m_mcBigLayerVec.push(param1);
      }
      
      public function update(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = Math.floor(param1 / 10);
         _loc3_ = 0;
         while(_loc3_ < _loc5_)
         {
            m_mcBigLayerVec[_loc3_].visible = false;
            _loc3_++;
         }
         var _loc2_:int = param1 % 10;
         _loc4_ = 1;
         while(_loc4_ <= _loc2_)
         {
            m_mcBigLayerVec[_loc5_]["fla_mc" + _loc4_].visible = false;
            _loc4_++;
         }
      }
   }
}

