package func.chuoPaoPao.ui
{
   import cfg.Global;
   import control.RenderControl;
   import control.load.ResetBitmap;
   import data.propData.PropBaseData;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import func.chuoPaoPao.ChuoPaoPaoControl;
   import func.chuoPaoPao.data.PaoPaoConfigData;
   import func.chuoPaoPao.data.PaoPaoConfigDataItem;
   import func.rewardBubble.RewardBubbleControl;
   import render.IRenderItem;
   import ui.commonComponent.CommonMouseZoom;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   
   public class BubbleItem implements IRenderItem
   {
      
      private static const STEP_ALPHA:Number = 1.2;
      
      private var m_content:MovieClip;
      
      private var m_confId:int;
      
      private var m_prop:PropBaseData;
      
      private var m_bigState:int;
      
      private var m_grid:F_absGrid;
      
      private var m_x:int;
      
      private var m_y:int;
      
      private var m_upSpeed:int;
      
      private var m_mouseHolder:CommonMouseZoom;
      
      private var m_mcGunzi:MovieClip;
      
      private var m_mcNormal:MovieClip;
      
      private var m_mcBroke:MovieClip;
      
      private var m_shape:Shape;
      
      private var m_scalex:Number = 1.3;
      
      private var m_scaley:Number = 1.3;
      
      private var m_tempBitmapData:BitmapData;
      
      private var m_initBmpData:BitmapData;
      
      private var m_currentBmpData:BitmapData;
      
      private var m_currentMatrix:Matrix = new Matrix();
      
      private var m_specialIconVec:Vector.<ResetBitmap>;
      
      private var m_currentAlpha:Number = 0.4;
      
      private var m_currentDir:int = 1;
      
      private var m_currentTransform:ColorTransform = new ColorTransform();
      
      private var m_rightSpeed:Number;
      
      private var m_rewardId:int;
      
      private var m_dataItem:PaoPaoConfigDataItem;
      
      private var m_completeFunc:Function;
      
      private var m_isSpecialBroke:Boolean = false;
      
      public function BubbleItem(param1:MovieClip, param2:int = -1)
      {
         var _loc3_:int = 0;
         var _loc4_:PaoPaoConfigDataItem = null;
         super();
         m_content = param1;
         m_mcGunzi = Global.g_ResourcesManager.getResForDisObj("ChuoPaoPao_Gun") as MovieClip;
         m_mcGunzi.stop();
         m_specialIconVec = new Vector.<ResetBitmap>();
         _loc3_ = 1;
         while(_loc3_ <= 2)
         {
            m_specialIconVec.push(new ResetBitmap("ChuoPaoPao_Special_Bmp" + _loc3_));
            _loc3_++;
         }
         m_currentBmpData = Global.g_ResourcesManager.getResForBitmap("ChuoPaoPao_Image_Paopao");
         m_tempBitmapData = new BitmapData(m_currentBmpData.width,m_currentBmpData.height,true,0);
         m_initBmpData = new BitmapData(m_currentBmpData.width,m_currentBmpData.height,true,0);
         m_grid = new F_absGrid(m_confId,m_content["fla_gridReward"]);
         if(param2 != -1)
         {
            m_confId = param2;
            _loc4_ = PaoPaoConfigData.getInstance().getItem(param2);
            if(_loc4_.prop)
            {
               m_grid.addOrUpdateIcon(_loc4_.prop);
            }
         }
         m_mcNormal = m_content["fla_mcBubble"];
         m_shape = new Shape();
         m_mcNormal.addChild(m_shape);
         m_mcBroke = m_content["fla_mcBroke"];
         m_mcNormal.addEventListener("click",onMouseClick);
      }
      
      public function get dataItem() : PaoPaoConfigDataItem
      {
         return m_dataItem;
      }
      
      public function get prop() : PropBaseData
      {
         return m_prop;
      }
      
      public function get rewardId() : int
      {
         return m_rewardId;
      }
      
      public function get y() : Number
      {
         return m_content.y;
      }
      
      public function set y(param1:Number) : void
      {
         m_y = param1;
         m_content.y = m_y;
      }
      
      public function get x() : Number
      {
         return m_content.x;
      }
      
      public function set x(param1:Number) : void
      {
         m_x = param1;
         m_content.x = m_x;
      }
      
      protected function onGunziUp(param1:MouseEvent) : void
      {
         m_mcGunzi.gotoAndStop(1);
      }
      
      protected function onGunziDown(param1:MouseEvent) : void
      {
         m_mcGunzi.gotoAndStop(2);
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         playBroke(false);
      }
      
      private function updateRewardItem() : void
      {
         var _loc1_:int = PaoPaoConfigData.getInstance().getItem(m_confId).uiIndex;
         ChuoPaoPaoControl.getInstance().updateRewardItem(_loc1_);
      }
      
      public function get upSpeed() : int
      {
         return m_upSpeed;
      }
      
      public function get content() : MovieClip
      {
         return m_content;
      }
      
      private function clickSpecial(param1:int) : void
      {
         switch(param1)
         {
            case 30094:
               ChuoPaoPaoControl.getInstance().clickClock();
               break;
            case 30117:
               ChuoPaoPaoControl.getInstance().clickBomb();
         }
      }
      
      public function set rewardId(param1:int) : void
      {
         m_rewardId = param1;
         m_confId = param1;
         var _loc2_:PaoPaoConfigDataItem = PaoPaoConfigData.getInstance().getItem(m_confId);
         m_dataItem = _loc2_;
         m_prop = _loc2_.prop;
         if(m_prop)
         {
            m_grid.addOrUpdateIcon(_loc2_.prop);
         }
         m_upSpeed = _loc2_.upSpeed;
         m_rightSpeed = CommonUtils.getRandomInRange(0,20) / 10;
         switch(_loc2_.bigState - 1)
         {
            case 0:
               m_scalex = 1;
               m_scaley = 1;
               break;
            case 1:
               m_scalex = 1.15;
               m_scaley = 1.15;
               break;
            case 2:
               m_scalex = 1.2;
               m_scaley = 1.2;
               break;
            case 3:
               m_scalex = 1.4;
               m_scaley = 1.4;
         }
         m_currentMatrix.scale(m_scalex,m_scaley);
         m_mcNormal.x = 0 - (m_currentBmpData.width * m_scalex / 2 - 33.5);
         m_mcNormal.y = 0 - (m_currentBmpData.height * m_scaley / 2 - 33.5);
      }
      
      public function playFloat(param1:Function) : void
      {
         RenderControl.getInstance().addItem(this);
         m_mcNormal.gotoAndPlay(1);
         m_mcNormal.visible = true;
         m_mcBroke.visible = false;
         m_mcBroke.gotoAndStop(1);
         m_completeFunc = param1;
      }
      
      public function playBroke(param1:Boolean = false) : void
      {
         m_isSpecialBroke = param1;
         RenderControl.getInstance().removeItem(this);
         m_mcBroke.addEventListener("enterFrame",onBrokeOver);
         m_mcBroke.gotoAndPlay(1);
         m_mcBroke.visible = true;
         m_mcNormal.visible = false;
         m_mcNormal.gotoAndStop(1);
      }
      
      protected function onBrokeOver(param1:Event) : void
      {
         var _loc2_:Point = null;
         var _loc4_:PaoPaoConfigDataItem = null;
         var _loc5_:int = 0;
         var _loc3_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc3_.currentFrame == _loc3_.totalFrames)
         {
            _loc3_.removeEventListener("enterFrame",onBrokeOver);
            _loc2_ = new Point();
            _loc4_ = PaoPaoConfigData.getInstance().getItem(m_confId);
            _loc5_ = _loc4_.uiIndex;
            _loc2_ = ChuoPaoPaoControl.getInstance().getRewardPoint(_loc5_);
            if(m_prop)
            {
               if(_loc4_.isSpecial == false && _loc2_)
               {
                  RewardBubbleControl.getInstance().addBubble(m_prop.itemId,1,new Point(m_content.x,m_content.y),0,_loc2_,updateRewardItem);
                  ChuoPaoPaoControl.getInstance().pushRewardPool(m_prop.itemId);
               }
               else if(m_isSpecialBroke == false)
               {
                  clickSpecial(m_prop.itemId);
               }
            }
            ChuoPaoPaoControl.getInstance().killBubble(this);
         }
      }
      
      public function stopWhenKill() : void
      {
         RenderControl.getInstance().removeItem(this);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         m_shape.graphics.clear();
         m_tempBitmapData.copyPixels(m_initBmpData,m_initBmpData.rect,new Point(0,0));
         var _loc3_:Number = m_currentAlpha + 1.2 * param1 / 1000 * m_currentDir;
         m_currentTransform.alphaMultiplier = _loc3_;
         m_currentAlpha = m_currentTransform.alphaMultiplier;
         if(m_currentAlpha >= 1 || m_currentAlpha <= 0.2)
         {
            m_currentDir *= -1;
         }
         m_tempBitmapData.draw(m_currentBmpData,null,m_currentTransform);
         m_shape.graphics.beginBitmapFill(m_tempBitmapData,m_currentMatrix,true,true);
         m_shape.graphics.drawRect(0,0,m_tempBitmapData.width * m_scalex,m_tempBitmapData.height * m_scaley);
         m_shape.graphics.endFill();
         var _loc2_:int = ChuoPaoPaoControl.getInstance().getCurrentSpeedOff();
         if(ChuoPaoPaoControl.getInstance().checkSpecialEnable(30094))
         {
            this.y -= 2;
         }
         else
         {
            this.y -= (this.upSpeed + _loc2_) * param1 / 1000;
         }
         if(this.y <= 0 - m_content.height)
         {
            onComplete();
         }
      }
      
      private function onComplete() : void
      {
         this.m_completeFunc(this);
      }
      
      public function destroy() : void
      {
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function get self() : DisplayObjectContainer
      {
         return m_content;
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
      }
   }
}

