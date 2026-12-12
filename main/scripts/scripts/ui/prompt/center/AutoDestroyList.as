package ui.prompt.center
{
   import animation.ITween;
   import cfg.Global;
   import control.GameStateControl;
   import control.TweenControl;
   import flash.events.EventDispatcher;
   
   public final class AutoDestroyList extends EventDispatcher implements ITween
   {
      
      private static var g_instance:AutoDestroyList;
      
      private var initX:int = 0;
      
      private var initY:int = 150;
      
      private var m_textList:Array = [];
      
      private var m_freeText:AutoDestroyText;
      
      private var m_topLimit:int = 0;
      
      private var m_freeText1:AutoDestroyTextMore;
      
      public function AutoDestroyList()
      {
         super();
         init();
      }
      
      public function setAutoTextInitX() : void
      {
         var _loc1_:AutoDestroyText = null;
         if(GameStateControl.getInstance().currentStateType == 6)
         {
            initX = 250;
         }
         else
         {
            initX = 370;
         }
         for each(_loc1_ in m_textList)
         {
            _loc1_.x = initX;
         }
      }
      
      private function init() : void
      {
         var _loc2_:AutoDestroyText = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            _loc2_ = new AutoDestroyText();
            _loc2_.y = initY - _loc2_.height * _loc1_;
            Global.g_SceneManager.addChildToScene(_loc2_,10);
            m_textList.push(_loc2_);
            _loc1_++;
         }
         m_topLimit = AutoDestroyText(m_textList[_loc1_ - 1]).y;
         m_freeText = m_textList[0] as AutoDestroyText;
         m_freeText1 = new AutoDestroyTextMore();
         TweenControl.getInstance().addTween(this);
      }
      
      private function layout() : void
      {
         var _loc1_:AutoDestroyText = null;
         for each(_loc1_ in m_textList)
         {
            _loc1_.y -= _loc1_.height;
            if(_loc1_.y < m_topLimit)
            {
               _loc1_.y = initY;
               m_freeText = _loc1_;
               m_freeText.visible = false;
            }
         }
      }
      
      public function setAutoText(param1:String) : void
      {
         m_freeText.text = param1;
         Global.g_SceneManager.LayerTop.setChildIndex(m_freeText,Global.g_SceneManager.LayerTop.numChildren - 1);
         layout();
      }
      
      public function setAutoTextMore(param1:String) : void
      {
         m_freeText1.text = param1;
         m_freeText1.x = 450;
         m_freeText1.y = 250;
         Global.g_SceneManager.addChildToScene(m_freeText1,10);
         layout();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:AutoDestroyText = null;
         for each(_loc2_ in m_textList)
         {
            _loc2_.refresh(param1);
         }
      }
      
      public function checkExitAutoText(param1:String) : Boolean
      {
         var _loc2_:AutoDestroyText = null;
         for each(_loc2_ in m_textList)
         {
            if(_loc2_.tipsText == param1 && !_loc2_.complete)
            {
               return true;
            }
         }
         return false;
      }
      
      public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
         this.m_freeText.destroy();
         this.m_freeText = null;
         this.m_textList = null;
         g_instance = null;
      }
   }
}

