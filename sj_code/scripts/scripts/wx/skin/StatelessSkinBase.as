package wx.skin
{
   import wx.core.EdgeMetrics;
   import wx.core.IStatelessSkin;
   
   public class StatelessSkinBase extends SkinBase implements IStatelessSkin
   {
      
      private var _width:int;
      
      private var _height:int;
      
      public function StatelessSkinBase()
      {
         super();
      }
      
      public function updateDisplayList(param1:int, param2:int) : void
      {
         if(this.edgeMetrics.left + this.edgeMetrics.right > param1)
         {
         }
         if(this.edgeMetrics.top + this.edgeMetrics.bottom > param2)
         {
         }
      }
      
      public function get edgeMetrics() : EdgeMetrics
      {
         return new EdgeMetrics();
      }
      
      override public function get width() : Number
      {
         return this._width;
      }
      
      override public function set width(param1:Number) : void
      {
         this._width = param1;
      }
      
      override public function get height() : Number
      {
         return this._height;
      }
      
      override public function set height(param1:Number) : void
      {
         this._height = param1;
      }
      
      override public function get x() : Number
      {
         return 0;
      }
      
      override public function set x(param1:Number) : void
      {
         throw new Error("does not set x");
      }
      
      override public function get y() : Number
      {
         return 0;
      }
      
      override public function set y(param1:Number) : void
      {
         throw new Error("does not set y");
      }
   }
}

