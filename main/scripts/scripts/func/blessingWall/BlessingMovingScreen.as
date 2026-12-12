package func.blessingWall
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.events.EventDispatcher;
   import flash.geom.Matrix;
   import uiComponent.text.F_label;
   
   public class BlessingMovingScreen extends EventDispatcher implements ITween
   {
      
      private static const MOVE_SPEED:int = 20;
      
      private var m_wallDescribeMc:MovieClip;
      
      private var m_wallShape:Shape;
      
      private var m_content:MovieClip;
      
      private var m_currentWallY:Number = 0;
      
      private var m_currentAdd:int;
      
      private var m_labelVec:Vector.<F_label>;
      
      private var m_mcBitmapData:BitmapData;
      
      private var m_lastText:int = 1;
      
      private var m_origionHeight:Number;
      
      public function BlessingMovingScreen(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_origionHeight = m_content.height;
         this.m_wallDescribeMc = Global.g_ResourcesManager.getResForDisObj("Fla_BlessWall_Mc") as MovieClip;
         m_wallShape = new Shape();
         m_labelVec = new Vector.<F_label>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_labelVec.push(new F_label(this.m_wallDescribeMc["fla_text" + (_loc1_ + 1)]));
            m_labelVec[_loc1_].htmlText = BlessingWallControl.getInstance().blessingData.getOneWord().getContent();
            m_labelVec[_loc1_].textColor = 16711680;
            m_labelVec[_loc1_].x = 0;
            _loc1_++;
         }
         this.m_content.addChild(m_wallShape);
         this.resetBitmap();
      }
      
      public function startMoving() : void
      {
         TweenControl.getInstance().addTween(this);
      }
      
      public function stopMoving() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      private function drawCurrentWall(param1:int) : void
      {
         m_wallShape.graphics.clear();
         var _loc2_:Matrix = new Matrix();
         _loc2_.ty = -param1;
         m_wallShape.graphics.beginBitmapFill(this.m_mcBitmapData,_loc2_);
         this.m_wallShape.graphics.drawRect(0,0,m_mcBitmapData.width,m_origionHeight);
         m_wallShape.graphics.endFill();
      }
      
      private function resetBitmap() : void
      {
         m_mcBitmapData = new BitmapData(this.m_wallDescribeMc.width,this.m_wallDescribeMc.height,true,0);
         m_mcBitmapData.draw(this.m_wallDescribeMc);
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:OneBlessingData = null;
         var _loc2_:int = 0;
         this.m_currentWallY += param1 * 20 / 1000;
         var _loc4_:Number = Number(m_labelVec[m_lastText].getSelf().y);
         if(m_lastText == 0)
         {
            _loc4_ = this.m_wallDescribeMc.height;
         }
         if(this.m_currentWallY > _loc4_)
         {
            _loc3_ = BlessingWallControl.getInstance().blessingData.getOneWord();
            if(_loc3_)
            {
               _loc2_ = (m_lastText + 5 - 1) % 5;
               this.m_labelVec[_loc2_].htmlText = _loc3_.getContent();
               m_labelVec[_loc2_].textColor = 16711680;
               m_labelVec[_loc2_].x = 0;
               this.resetBitmap();
            }
            m_lastText = (m_lastText + 1) % 5;
         }
         if(this.m_currentWallY > this.m_wallDescribeMc.height)
         {
            this.m_currentWallY -= this.m_wallDescribeMc.height;
         }
         this.drawCurrentWall(m_currentWallY);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

