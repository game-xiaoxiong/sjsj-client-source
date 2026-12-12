package render.map
{
   import cfg.staticCFG;
   import control.load.IBitmapDataHolder;
   import control.map.MapTransportControl;
   import data.IActionDataHolder;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.DropShadowFilter;
   import flash.geom.Matrix;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import render.IRenderItem;
   import render.cell.CellGraphicsWrapper;
   import render.cell.ICell;
   import utils.ColorMatrix;
   import utils.DisplayObjectUtils;
   
   public final class Transport extends Sprite implements IRenderItem
   {
      
      private static const ACT_TRANSPROT_ID:int = 9999;
      
      private static var g_txtBox:TextField;
      
      private static var g_glowInstance:DropShadowFilter = new DropShadowFilter(0,0,0,1,2,2,101,1);
      
      private static var g_glowCity:DropShadowFilter = new DropShadowFilter(0,0,0,1,2,2,101,1);
      
      private static var g_nameMatrix:Matrix = new Matrix();
      
      private var m_nameBitmapData:BitmapData;
      
      private var m_bitmapDataHolder:IBitmapDataHolder;
      
      private var m_actionDataHolder:IActionDataHolder;
      
      private var m_body:ICell;
      
      private var m_id:int;
      
      private var m_title:String;
      
      private var m_hide:Boolean;
      
      private var m_storyHide:Boolean;
      
      private var m_redPercent:int;
      
      private var m_isChangeRed:Boolean;
      
      private var m_changeRedSpeed:int = 1000;
      
      private var m_matrixHue:int = 88;
      
      private var m_matrixSatu:int = 8;
      
      private var m_transportShow:DisplayObject;
      
      private var m_isInView:Boolean;
      
      public function Transport(param1:int, param2:String, param3:IBitmapDataHolder, param4:IActionDataHolder)
      {
         super();
         m_title = param2;
         m_id = param1;
         m_actionDataHolder = param4;
         m_bitmapDataHolder = param3;
         init();
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      private function init() : void
      {
         mouseChildren = false;
         mouseEnabled = false;
         m_body = new CellGraphicsWrapper(m_bitmapDataHolder,graphics);
         m_body.reset(m_actionDataHolder.getActionData("ACT_movie",-1,9999));
         if(g_txtBox == null)
         {
            g_txtBox = new TextField();
         }
         drawName();
         graphics.clear();
         m_body.render(0);
         renderName();
      }
      
      public function changeRed() : void
      {
         this.m_isChangeRed = true;
      }
      
      private function renderRed(param1:int) : void
      {
         var _loc2_:ColorMatrix = null;
         if(!m_isChangeRed && m_redPercent <= 0)
         {
            return;
         }
         if(m_isChangeRed)
         {
            m_redPercent += param1 * 100 / m_changeRedSpeed;
            if(m_redPercent >= 100)
            {
               m_redPercent = 100;
               m_isChangeRed = false;
            }
         }
         else
         {
            m_redPercent -= param1 * 100 / m_changeRedSpeed;
            if(m_redPercent <= 0)
            {
               m_redPercent = 0;
               m_isChangeRed = false;
            }
         }
         if(this.m_redPercent <= 0)
         {
            this.filters = null;
         }
         else
         {
            _loc2_ = new ColorMatrix();
            _loc2_.adjustColor(0,0,m_matrixSatu * m_redPercent / 100,m_matrixHue * m_redPercent / 100);
            this.filters = [new ColorMatrixFilter(_loc2_)];
         }
      }
      
      public function refresh(param1:int) : void
      {
         if(staticCFG.isStageActivate == false)
         {
            return;
         }
         graphics.clear();
         if(MapTransportControl.getInstance().transportShow != m_transportShow)
         {
            this.removeObjectShow();
            this.addTransportShow();
         }
         if(m_transportShow)
         {
            return;
         }
         m_body.render(param1);
         this.renderRed(param1);
         renderName();
      }
      
      private function removeObjectShow() : void
      {
         if(m_transportShow)
         {
            this.removeChild(m_transportShow);
            m_transportShow = null;
         }
      }
      
      private function addTransportShow() : void
      {
         if(MapTransportControl.getInstance().transportShow)
         {
            m_transportShow = MapTransportControl.getInstance().transportShow;
            this.addChild(m_transportShow);
            DisplayObjectUtils.playMovieClip(m_transportShow as MovieClip);
         }
      }
      
      private function renderName() : void
      {
         g_nameMatrix.identity();
         g_nameMatrix.tx = m_nameBitmapData.width * -0.5;
         g_nameMatrix.ty = -75;
         graphics.beginBitmapFill(m_nameBitmapData,g_nameMatrix,false);
         graphics.drawRect(g_nameMatrix.tx,g_nameMatrix.ty,m_nameBitmapData.width,m_nameBitmapData.height);
      }
      
      private function drawName() : void
      {
         var _loc1_:uint = 0;
         g_txtBox.textColor = 16777215;
         g_txtBox.autoSize = "left";
         g_txtBox.defaultTextFormat = new TextFormat("宋体",12,_loc1_,false,false,false,null,null,"center",null,null,null,2);
         if(m_id < 0)
         {
            _loc1_ = 16736256;
            g_txtBox.filters = [g_glowInstance];
         }
         else
         {
            _loc1_ = 10545408;
            g_txtBox.filters = [g_glowCity];
         }
         g_txtBox.text = m_title;
         g_txtBox.textColor = _loc1_;
         if(m_nameBitmapData)
         {
            m_nameBitmapData.dispose();
         }
         m_nameBitmapData = new BitmapData(g_txtBox.textWidth + 4,g_txtBox.textHeight + 2,true,0);
         m_nameBitmapData.draw(g_txtBox);
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function get self() : DisplayObjectContainer
      {
         return this;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function destroy() : void
      {
         m_bitmapDataHolder = null;
         m_actionDataHolder = null;
         m_body.destroy();
         m_body = null;
      }
      
      public function get hide() : Boolean
      {
         return m_hide || m_storyHide;
      }
      
      public function checkVisible() : void
      {
         if(m_hide || m_storyHide || !m_isInView)
         {
            this.visible = false;
         }
         else
         {
            this.visible = true;
         }
      }
      
      public function set hide(param1:Boolean) : void
      {
         this.m_hide = param1;
         this.checkVisible();
      }
      
      public function set isInView(param1:Boolean) : void
      {
         m_isInView = param1;
         this.checkVisible();
      }
      
      public function set storyHide(param1:Boolean) : void
      {
         m_storyHide = param1;
         this.checkVisible();
      }
   }
}

