package ui.sysRight
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.events.EventDispatcher;
   
   public class SysRightControl extends EventDispatcher implements ITween
   {
      
      private static var g_instance:SysRightControl;
      
      private var m_textList:Array;
      
      private var m_curText:InfoText;
      
      public function SysRightControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : SysRightControl
      {
         if(!g_instance)
         {
            g_instance = new SysRightControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         var _loc2_:int = 0;
         var _loc1_:InfoText = null;
         this.m_textList = [];
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = new InfoText();
            this.m_textList.push(_loc1_);
            _loc2_++;
         }
         TweenControl.getInstance().addTweenBefore(this);
      }
      
      public function addSysPrompt(param1:String) : void
      {
         this.m_curText = this.m_textList.shift();
         this.m_curText.text = param1;
         this.m_textList.push(this.m_curText);
         this.layout();
      }
      
      private function layout() : void
      {
         var _loc2_:int = 0;
         var _loc1_:InfoText = null;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = this.m_textList[_loc2_] as InfoText;
            _loc1_.x = 1000 - _loc1_.width - 5;
            _loc1_.y = 560 - 170 + _loc1_.height * _loc2_;
            Global.g_SceneManager.addChildToScene(_loc1_,9);
            _loc2_++;
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:InfoText = null;
         for each(_loc2_ in this.m_textList)
         {
            _loc2_.refresh(param1);
         }
      }
      
      public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
   }
}

