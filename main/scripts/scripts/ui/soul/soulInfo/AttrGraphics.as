package ui.soul.soulInfo
{
   import flash.display.Shape;
   
   public class AttrGraphics extends Shape
   {
      
      private const attrIndex:Array = [7,2,3,4,6,5];
      
      private const maxValue:Array = [600,763,752,516,468,588];
      
      private const maxRadius:int = 63;
      
      private var m_radius:int;
      
      private var m_xArr:Array;
      
      private var m_yArr:Array;
      
      private var m_value:Array;
      
      private var m_equipValue:Array;
      
      private var m_maxValue:Array;
      
      public function AttrGraphics()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         m_radius = 63;
         m_xArr = [0.866,0,-0.866,-0.866,0,0.866];
         m_yArr = [-0.5,-1,-0.5,0.5,1,0.5];
         m_value = [20,30,40,60,60,60];
         m_maxValue = [30,30,35,55,40,60];
         m_equipValue = [0,0,0,0,0,0];
         draw();
      }
      
      public function updateAttr(param1:Array, param2:Array, param3:Array, param4:int) : void
      {
         var _loc5_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < m_value.length)
         {
            m_value[_loc5_] = param1[attrIndex[_loc5_]] / maxValue[_loc5_] * 63;
            m_maxValue[_loc5_] = param3[attrIndex[_loc5_]] / maxValue[_loc5_] * 63;
            m_equipValue[_loc5_] = (param1[attrIndex[_loc5_]] - param2[attrIndex[_loc5_]]) / maxValue[_loc5_] * 63;
            if(_loc5_ == 2)
            {
               m_value[_loc5_] = (param1[attrIndex[_loc5_]] + param1[0] / 100) / maxValue[_loc5_] * 63;
               m_maxValue[_loc5_] = (param3[attrIndex[_loc5_]] + param3[0] / 100) / maxValue[_loc5_] * 63;
               m_equipValue[_loc5_] = (param1[attrIndex[_loc5_]] - param2[attrIndex[_loc5_]] + param1[0] / 100) / maxValue[_loc5_] * 63;
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < m_value.length)
         {
            if(m_value[_loc5_] > 63)
            {
               m_value[_loc5_] = 63;
            }
            if(m_maxValue[_loc5_] > 63)
            {
               m_maxValue[_loc5_] = 63;
            }
            if(m_equipValue[_loc5_] > 63)
            {
               m_equipValue[_loc5_] = 63;
            }
            _loc5_++;
         }
         draw();
      }
      
      private function draw() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         graphics.clear();
         _loc3_ = m_xArr[0] * m_value[0];
         _loc2_ = m_yArr[0] * m_value[0];
         graphics.beginFill(4980550,0.4);
         graphics.lineStyle(2,65280,0.8);
         graphics.moveTo(_loc3_,_loc2_);
         _loc1_ = 1;
         while(_loc1_ < m_xArr.length)
         {
            _loc3_ = m_xArr[_loc1_] * m_value[_loc1_];
            _loc2_ = m_yArr[_loc1_] * m_value[_loc1_];
            graphics.lineTo(_loc3_,_loc2_);
            _loc1_++;
         }
         _loc3_ = m_xArr[0] * m_value[0];
         _loc2_ = m_yArr[0] * m_value[0];
         graphics.lineTo(_loc3_,_loc2_);
         _loc3_ = m_xArr[0] * m_equipValue[0];
         _loc2_ = m_yArr[0] * m_equipValue[0];
         graphics.lineStyle(1,7146854,0.8);
         graphics.moveTo(_loc3_,_loc2_);
         graphics.beginFill(16584182,0.35);
         _loc1_ = 1;
         while(_loc1_ < m_xArr.length)
         {
            _loc3_ = m_xArr[_loc1_] * m_equipValue[_loc1_];
            _loc2_ = m_yArr[_loc1_] * m_equipValue[_loc1_];
            graphics.lineTo(_loc3_,_loc2_);
            _loc1_++;
         }
         _loc3_ = m_xArr[0] * m_equipValue[0];
         _loc2_ = m_yArr[0] * m_equipValue[0];
         graphics.lineTo(_loc3_,_loc2_);
         graphics.endFill();
         _loc3_ = m_xArr[0] * m_maxValue[0];
         _loc2_ = m_yArr[0] * m_maxValue[0];
         graphics.moveTo(_loc3_,_loc2_);
         graphics.lineStyle(2,0,0.6);
         _loc1_ = 1;
         while(_loc1_ < m_xArr.length)
         {
            _loc3_ = m_xArr[_loc1_] * m_maxValue[_loc1_];
            _loc2_ = m_yArr[_loc1_] * m_maxValue[_loc1_];
            graphics.lineTo(_loc3_,_loc2_);
            _loc1_++;
         }
         _loc3_ = m_xArr[0] * m_maxValue[0];
         _loc2_ = m_yArr[0] * m_maxValue[0];
         graphics.lineTo(_loc3_,_loc2_);
      }
   }
}

