package ui.adventure
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.Adventure.AdventureGroup;
   import flash.events.EventDispatcher;
   
   public class AdventureTipControl extends EventDispatcher implements ITween
   {
      
      private static var m_instance:AdventureTipControl;
      
      private var m_view:AdventureTip;
      
      private var m_data:AdventureGroup;
      
      private var m_delayTime:int;
      
      public function AdventureTipControl()
      {
         super();
         init();
      }
      
      public static function getInstance() : AdventureTipControl
      {
         if(!m_instance)
         {
            m_instance = new AdventureTipControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         m_view = new AdventureTip();
      }
      
      public function showTip(param1:AdventureGroup) : void
      {
         m_data = param1;
         m_delayTime = 300;
         TweenControl.getInstance().addTween(this);
      }
      
      private function delayShowTip() : void
      {
         m_view.update(m_data);
         setViewPoint();
         TweenControl.getInstance().removeTween(this);
         Global.g_SceneManager.addChildToScene(m_view,9);
      }
      
      private function setViewPoint() : void
      {
         var _loc4_:* = null;
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc5_:Number = Global.g_Stage.mouseX + 5;
         var _loc3_:Number = Global.g_Stage.mouseY + 20;
         _loc1_ = this.m_view.height;
         _loc2_ = 0;
         _loc3_ -= m_view.height;
         if(_loc5_ < _loc2_)
         {
            _loc5_ = _loc2_;
         }
         else if(_loc5_ + this.m_view.width > 1000)
         {
            _loc5_ = _loc5_ - m_view.width - 5;
         }
         if(_loc3_ < 0)
         {
            _loc3_ = 0;
         }
         else if(_loc3_ + _loc1_ > 560)
         {
            _loc3_ = 560 - _loc1_;
         }
         m_view.x = _loc5_;
         m_view.y = _loc3_;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_delayTime < 0)
         {
            delayShowTip();
         }
         m_delayTime -= param1;
      }
      
      public function destroy() : void
      {
      }
      
      public function hideTip() : void
      {
         if(m_view.parent)
         {
            m_view.parent.removeChild(m_view);
         }
         TweenControl.getInstance().removeTween(this);
      }
      
      public function updateTip(param1:AdventureGroup) : void
      {
      }
   }
}

