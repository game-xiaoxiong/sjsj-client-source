package render.sceneEffect
{
   import control.data.DataActionControl;
   import control.load.IBitmapDataHolder;
   import control.map.MapGridControl;
   import data.ActionData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import render.IRenderItem;
   import render.cell.CellGraphicsWrapper;
   import utils.MoveUtils;
   
   public class SelectCircle extends Sprite implements IRenderItem
   {
      
      private var m_shadowMatrix:Matrix;
      
      private var m_bitmapDataHolder:IBitmapDataHolder;
      
      private var moveSpeed:Number = 0.35;
      
      private var body:CellGraphicsWrapper;
      
      private var m_actionData:ActionData;
      
      private var m_blockMove:Boolean;
      
      public function SelectCircle(param1:IBitmapDataHolder)
      {
         super();
         m_bitmapDataHolder = param1;
         init();
      }
      
      private function init() : void
      {
         mouseChildren = false;
         mouseEnabled = false;
         body = new CellGraphicsWrapper(m_bitmapDataHolder,graphics);
         m_actionData = DataActionControl.getInstance().getActionData("ACT_movie",-1,1000);
         body.reset(m_actionData);
         body.render(0);
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         graphics.clear();
         body.render(param1);
         if(this.blockMove)
         {
            return;
         }
         var _loc10_:int = MoveUtils.getDir();
         var _loc8_:int = _loc10_ & (8 | 0x0A);
         var _loc11_:int = _loc10_ & (4 | 5);
         if(_loc8_ == 8)
         {
            _loc9_ = -1;
         }
         else if(_loc8_ == 10)
         {
            _loc9_ = 1;
         }
         if(_loc11_ == 5)
         {
            _loc4_ = -1;
         }
         else if(_loc11_ == 4)
         {
            _loc4_ = 1;
         }
         var _loc7_:int = moveSpeed * param1 * _loc9_;
         var _loc12_:int = moveSpeed * param1 * _loc4_;
         var _loc5_:Number = x + _loc7_;
         var _loc6_:Number = y + _loc12_;
         var _loc3_:int = x;
         var _loc2_:int = y;
         x = MapGridControl.getInstance().mapBoardCheckX(_loc3_,_loc2_,_loc5_,_loc6_);
         if(_loc2_ != _loc6_)
         {
            y = MapGridControl.getInstance().mapBoardCheckY(x,_loc2_,x,_loc6_);
         }
      }
      
      public function destroy() : void
      {
         graphics.clear();
         body.reset(m_actionData);
      }
      
      public function get self() : DisplayObjectContainer
      {
         return this;
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function get blockMove() : Boolean
      {
         return m_blockMove;
      }
      
      public function set blockMove(param1:Boolean) : void
      {
         m_blockMove = param1;
      }
   }
}

