package Empowerment.base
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
         this.init();
      }
      
      private function init() : void
      {
         this.m_radius = this.maxRadius;
         this.m_xArr = [0.866,0,-0.866,-0.866,0,0.866];
         this.m_yArr = [-0.5,-1,-0.5,0.5,1,0.5];
         this.m_value = [20,30,40,60,60,60];
         this.m_maxValue = [30,30,35,55,40,60];
         this.m_equipValue = [0,0,0,0,0,0];
         this.draw();
      }
      
      public function updateAttr(param1:Array, param2:Array, param3:Array, param4:int) : void
      {
         var _loc5_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < this.m_value.length)
         {
            this.m_value[_loc5_] = param1[this.attrIndex[_loc5_]] / this.maxValue[_loc5_] * this.maxRadius;
            this.m_maxValue[_loc5_] = param3[this.attrIndex[_loc5_]] / this.maxValue[_loc5_] * this.maxRadius;
            this.m_equipValue[_loc5_] = (param1[this.attrIndex[_loc5_]] - param2[this.attrIndex[_loc5_]]) / this.maxValue[_loc5_] * this.maxRadius;
            if(_loc5_ == 2)
            {
               this.m_value[_loc5_] = (param1[this.attrIndex[_loc5_]] + param1[0] / 100) / this.maxValue[_loc5_] * this.maxRadius;
               this.m_maxValue[_loc5_] = (param3[this.attrIndex[_loc5_]] + param3[0] / 100) / this.maxValue[_loc5_] * this.maxRadius;
               this.m_equipValue[_loc5_] = (param1[this.attrIndex[_loc5_]] - param2[this.attrIndex[_loc5_]] + param1[0] / 100) / this.maxValue[_loc5_] * this.maxRadius;
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < this.m_value.length)
         {
            if(this.m_value[_loc5_] > this.maxRadius)
            {
               this.m_value[_loc5_] = this.maxRadius;
            }
            if(this.m_maxValue[_loc5_] > this.maxRadius)
            {
               this.m_maxValue[_loc5_] = this.maxRadius;
            }
            if(this.m_equipValue[_loc5_] > this.maxRadius)
            {
               this.m_equipValue[_loc5_] = this.maxRadius;
            }
            _loc5_++;
         }
         this.draw();
      }
      
      private function draw() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         graphics.clear();
         _loc1_ = this.m_xArr[0] * this.m_value[0];
         _loc2_ = this.m_yArr[0] * this.m_value[0];
         graphics.beginFill(4980550,0.4);
         graphics.lineStyle(2,65280,0.8);
         graphics.moveTo(_loc1_,_loc2_);
         _loc3_ = 1;
         while(_loc3_ < this.m_xArr.length)
         {
            _loc1_ = this.m_xArr[_loc3_] * this.m_value[_loc3_];
            _loc2_ = this.m_yArr[_loc3_] * this.m_value[_loc3_];
            graphics.lineTo(_loc1_,_loc2_);
            _loc3_++;
         }
         _loc1_ = this.m_xArr[0] * this.m_value[0];
         _loc2_ = this.m_yArr[0] * this.m_value[0];
         graphics.lineTo(_loc1_,_loc2_);
         _loc1_ = this.m_xArr[0] * this.m_equipValue[0];
         _loc2_ = this.m_yArr[0] * this.m_equipValue[0];
         graphics.lineStyle(1,7146854,0.8);
         graphics.moveTo(_loc1_,_loc2_);
         graphics.beginFill(16584182,0.35);
         _loc3_ = 1;
         while(_loc3_ < this.m_xArr.length)
         {
            _loc1_ = this.m_xArr[_loc3_] * this.m_equipValue[_loc3_];
            _loc2_ = this.m_yArr[_loc3_] * this.m_equipValue[_loc3_];
            graphics.lineTo(_loc1_,_loc2_);
            _loc3_++;
         }
         _loc1_ = this.m_xArr[0] * this.m_equipValue[0];
         _loc2_ = this.m_yArr[0] * this.m_equipValue[0];
         graphics.lineTo(_loc1_,_loc2_);
         graphics.endFill();
         _loc1_ = this.m_xArr[0] * this.m_maxValue[0];
         _loc2_ = this.m_yArr[0] * this.m_maxValue[0];
         graphics.moveTo(_loc1_,_loc2_);
         graphics.lineStyle(2,0,0.6);
         _loc3_ = 1;
         while(_loc3_ < this.m_xArr.length)
         {
            _loc1_ = this.m_xArr[_loc3_] * this.m_maxValue[_loc3_];
            _loc2_ = this.m_yArr[_loc3_] * this.m_maxValue[_loc3_];
            graphics.lineTo(_loc1_,_loc2_);
            _loc3_++;
         }
         _loc1_ = this.m_xArr[0] * this.m_maxValue[0];
         _loc2_ = this.m_yArr[0] * this.m_maxValue[0];
         graphics.lineTo(_loc1_,_loc2_);
      }
   }
}

