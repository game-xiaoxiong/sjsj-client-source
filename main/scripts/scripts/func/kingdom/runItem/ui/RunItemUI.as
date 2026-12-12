package func.kingdom.runItem.ui
{
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import func.kingdom.runItem.tween.RunItemTween;
   import ui.prompt.PromptControl;
   
   public class RunItemUI extends EventDispatcher
   {
      
      private var _m_content:MovieClip;
      
      private var _m_said:String;
      
      private var m_runItemTween:RunItemTween;
      
      private var m_tweenType:int;
      
      private var m_isAppear:Boolean = true;
      
      private var m_isCanShow:Boolean = true;
      
      public function RunItemUI(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_content.buttonMode = true;
         m_content.addEventListener("click",onItemClick);
         m_runItemTween = new RunItemTween(this);
      }
      
      public function get isCanShow() : Boolean
      {
         return m_isCanShow;
      }
      
      public function set isCanShow(param1:Boolean) : void
      {
         m_isCanShow = param1;
         if(!m_isCanShow)
         {
            this.hide();
         }
      }
      
      public function get m_content() : MovieClip
      {
         return _m_content;
      }
      
      public function set m_content(param1:MovieClip) : void
      {
         _m_content = param1;
      }
      
      protected function onItemClick(param1:MouseEvent) : void
      {
         PromptControl.getInstance().debugText("点击了一个走来走去的物体");
         dispatchEvent(new MouseEvent("click"));
      }
      
      public function get tweenType() : int
      {
         return m_tweenType;
      }
      
      public function set tweenType(param1:int) : void
      {
         m_tweenType = param1;
         m_runItemTween.currentArea = m_tweenType;
      }
      
      public function hide() : void
      {
         m_runItemTween.hide();
      }
      
      public function appearRun() : void
      {
         m_runItemTween.appearRun();
      }
      
      public function appearStand() : void
      {
         m_runItemTween.appearStand();
      }
   }
}

