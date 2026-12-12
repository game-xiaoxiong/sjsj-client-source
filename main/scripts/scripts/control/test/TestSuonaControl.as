package control.test
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import ui.PopUpControl;
   import ui.test.TestSuonaPanel;
   import ui.test.TestSuonaTypeChoose;
   import ui.test.TextContentItem;
   import ui.uiLoad.UILoadControl;
   
   public class TestSuonaControl extends EventDispatcher implements IResetResourceWithProgress
   {
      
      private static var g_instance:TestSuonaControl;
      
      private var m_loadComplete:Boolean;
      
      private var m_toBeOpen:Boolean;
      
      private var m_panel:TestSuonaPanel;
      
      private var m_choice:TestSuonaTypeChoose;
      
      private var m_itemToChooseType:TextContentItem;
      
      public function TestSuonaControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("TestSuonaControl是单例");
         }
         Global.g_ResourcesManager.loadingSwf("TestSuona",this);
         trace("开始测试喇叭模块");
         UILoadControl.getInstance().target = this;
      }
      
      public static function getInstance() : TestSuonaControl
      {
         if(!g_instance)
         {
            g_instance = new TestSuonaControl();
         }
         return g_instance;
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         trace("加载房间模块完毕：");
         UILoadControl.getInstance().onComplete(this);
         this.m_loadComplete = true;
         this.creatItem();
         if(m_toBeOpen)
         {
            this.openPanel();
         }
      }
      
      public function onProgress(param1:Number) : void
      {
         UILoadControl.getInstance().onProgress(param1,this);
      }
      
      private function creatItem() : void
      {
         this.m_panel = new TestSuonaPanel(Global.g_ResourcesManager.getResForDisObj("FLA_CLASSMCSUONACONTENT") as MovieClip);
         this.m_choice = new TestSuonaTypeChoose(Global.g_ResourcesManager.getResForDisObj("FLA_CLASSMCTYPECHOICE") as MovieClip);
      }
      
      public function openPanel() : void
      {
         if(this.m_loadComplete)
         {
            PopUpControl.addPopUp(this.m_panel);
         }
         else
         {
            m_toBeOpen = true;
            trace("打开测试喇叭面板，未加载成功。");
         }
      }
      
      public function onChooseItemType(param1:TextContentItem) : void
      {
         this.m_itemToChooseType = param1;
         this.m_choice.setPosition(param1.x + 30,param1.y);
         this.m_choice.addToParent(m_panel.content);
      }
      
      public function onChooseType(param1:int) : void
      {
         this.m_choice.clear();
         this.m_itemToChooseType.type = param1;
      }
   }
}

