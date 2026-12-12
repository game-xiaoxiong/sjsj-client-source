package func.pumpkinCity.ui.post
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.kingdom.KingdomModule;
   import uiComponent.window.F_window;
   
   public class PumpkinPost extends F_window
   {
      
      private var m_arrTips:Array = ["新一年的战鬼王将由战鬼们票选而出！","于吉变出的战鬼猎人幻象，成为战鬼杀戮练习对象。","战鬼们互相杀戮，夺取头衔的重要战场。","弱小的战鬼将在此成为“妖兽”的粮食。（战鬼果然凶残啊。）","来自冥界的鬼船，载满能使战鬼变强的奖励。（将奖励通通赢过来，一件不留！）"];
      
      public function PumpkinPost()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = true;
         m_barType = 2;
         m_resourceList = ["PumpkinPostNew1"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_PumpkinPost") as MovieClip;
         this.initName();
         super.createChildren();
      }
      
      private function initName() : void
      {
         var _loc1_:SimpleButton = m_mainView["fla_btnEnterCity"];
         _loc1_.addEventListener("click",onBtnClick);
      }
      
      protected function onBtnClick(param1:MouseEvent) : void
      {
         this.hide();
         KingdomModule.getInstance().openPanel();
      }
   }
}

