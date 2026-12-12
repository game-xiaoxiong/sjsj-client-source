package wx.core
{
   public class EdgeMetrics
   {
      
      public var bottom:int;
      
      public var left:int;
      
      public var right:int;
      
      public var top:int;
      
      public function EdgeMetrics(param1:int = 0, param2:int = 0, param3:int = 0, param4:int = 0)
      {
         super();
         this.left = param1;
         this.top = param2;
         this.right = param3;
         this.bottom = param4;
      }
   }
}

