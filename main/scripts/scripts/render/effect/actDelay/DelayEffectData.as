package render.effect.actDelay
{
   import flash.filters.ColorMatrixFilter;
   
   public class DelayEffectData
   {
      
      public var num:int;
      
      public var delayFrame:int;
      
      public var firAlpha:Number;
      
      public var minusAlpha:Number;
      
      public var filterType:int;
      
      public var colorR:int;
      
      public var colorG:int;
      
      public var colorB:int;
      
      public function DelayEffectData()
      {
         super();
      }
      
      public function getFilter() : Array
      {
         var _loc1_:* = null;
         return [new ColorMatrixFilter([0.3086,0.6094,0.082,0,colorR,0.3086,0.6094,0.082,0,colorG,0.3086,0.6094,0.082,0,colorB,0,0,0,1,0])];
      }
   }
}

