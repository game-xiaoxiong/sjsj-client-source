package ui.mainUI.tigerTreasureBox.tween
{
   import animation.ITween;
   import control.TweenControl;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import flash.filters.BlurFilter;
   import ui.mainUI.tigerTreasureBox.data.TigerMachineData;
   import utils.baseAnimation.event.AnimationEvent;
   
   public class AvatarTween extends EventDispatcher implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_avatarStrArr:Array = [];
      
      public var m_startIndex:int = 0;
      
      private var m_disTime:Number = 0;
      
      private var m_startBlurY:int = 68;
      
      private const LEAST_TIME:Number = 83;
      
      private var m_blur:BlurFilter;
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_resultIndex:int;
      
      private var m_orderIndex:int;
      
      private var m_countChange:int = 0;
      
      public function AvatarTween(param1:MovieClip, param2:int, param3:int = 0)
      {
         var _loc4_:int = 0;
         super();
         m_orderIndex = param3;
         this.m_content = param1;
         this.m_resultIndex = param2;
         m_startIndex = m_resultIndex;
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_avatarStrArr[_loc4_] = DataSoulAvatarControl.getInstance().getSoulAvata(TigerMachineData.getInstance().avatarIDArr[_loc4_]).battleAvatar;
            _loc4_++;
         }
         m_blur = new BlurFilter();
         m_blur.blurX = 0;
         m_blur.blurY = m_startBlurY;
         m_blur.quality = 2;
         m_resetBitmap = m_content.getChildAt(m_content.numChildren - 1) as ResetBitmap;
      }
      
      public function get complete() : Boolean
      {
         return true;
      }
      
      public function refresh(param1:int) : void
      {
         m_disTime += param1;
         if(m_disTime >= 83)
         {
            m_disTime = 0;
            change();
         }
      }
      
      public function change() : void
      {
         if(m_countChange < 0)
         {
            TweenControl.getInstance().removeTween(this);
            dispatchEvent(new AnimationEvent("STOP"));
            return;
         }
         if(m_countChange < m_orderIndex * 8)
         {
            m_countChange = m_countChange + 1;
         }
         else
         {
            m_blur.blurY -= 3;
         }
         if(m_blur.blurY < 8)
         {
            m_blur.blurY = 0;
         }
         m_content.filters = [m_blur];
         var _loc1_:int = m_startIndex++ % 3;
         if(m_blur.blurY == 0)
         {
            m_resetBitmap.getBitmapDataByStr(m_avatarStrArr[m_resultIndex]);
            m_countChange = -1;
         }
         else
         {
            m_resetBitmap.getBitmapDataByStr(m_avatarStrArr[_loc1_]);
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

