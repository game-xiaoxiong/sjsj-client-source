package newFunc.mentalMethod
{
   import cfg.Global;
   import event.GameEvent;
   import flash.events.Event;
   import module.ModuleWithProgressBar;
   import ui.newGuide.NewGuideDataControl;
   import ui.newGuide.OneGuide;
   import ui.newGuide.OneGuideData;
   
   public class MentslMethodGuideControl extends ModuleWithProgressBar
   {
      
      private static var g_instance:MentslMethodGuideControl;
      
      public static var isInGuide:Boolean;
      
      public static var hasShowGuide:Boolean;
      
      private var m_data:OneGuideData;
      
      private var m_myGuide:OneGuide;
      
      private var m_curIndex:int;
      
      public function MentslMethodGuideControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("OrbmentGuideControl 是单例");
         }
         initData();
      }
      
      public static function getInstance() : MentslMethodGuideControl
      {
         if(!g_instance)
         {
            g_instance = new MentslMethodGuideControl();
         }
         return g_instance;
      }
      
      public function get curIndex() : int
      {
         return this.m_curIndex;
      }
      
      private function initData() : void
      {
         this.m_barType = 2;
         m_myGuide = new OneGuide();
      }
      
      private function startLoading() : void
      {
         this.loadSwf("DialogPanel",true);
         trace("开始加载新手指引美术资源");
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         startGuide();
      }
      
      private function startGuide() : void
      {
         if(m_data != null)
         {
            m_myGuide.addEventListener("complete",onOneGuideComplete);
            m_myGuide.resetData(m_data);
         }
         else
         {
            m_myGuide.resetData(null);
            Global.g_LocalEvents.dispatchEvent(new GameEvent("Orbment_Guide_End"));
         }
      }
      
      public function showGuide(param1:int) : void
      {
         isInGuide = true;
         m_curIndex = param1 + 3000;
         m_data = NewGuideDataControl.getInstance().getTypeData(m_curIndex);
         if(!this.m_isComplete)
         {
            this.startLoading();
         }
         else
         {
            startGuide();
         }
      }
      
      private function onOneGuideComplete(param1:Event) : void
      {
         if(this.m_data.nextStep == 0)
         {
            this.m_curIndex++;
         }
         else
         {
            this.m_curIndex = this.m_data.nextStep;
         }
         m_data = NewGuideDataControl.getInstance().getTypeData(m_curIndex);
         if(!m_data)
         {
            this.m_myGuide.resetData(null);
            this.m_myGuide.removeEventListener("complete",onOneGuideComplete);
            Global.g_LocalEvents.dispatchEvent(new GameEvent("Orbment_Guide_End"));
            isInGuide = false;
         }
         else
         {
            this.m_myGuide.resetData(m_data);
         }
      }
   }
}

