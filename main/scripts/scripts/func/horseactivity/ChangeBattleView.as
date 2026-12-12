package func.horseactivity
{
   import cfg.Global;
   import flash.display.MovieClip;
   import uiComponent.window.F_window;
   
   public class ChangeBattleView extends F_window
   {
      
      private var m_vecItems:Vector.<BattleItem>;
      
      public function ChangeBattleView(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["ChenGongChangeUI"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_ChenGongChange_ChangeBattle") as MovieClip;
         initPanle();
         super.createChildren();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateData();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      private function initPanle() : void
      {
         var _loc1_:int = 0;
         m_vecItems = new Vector.<BattleItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_vecItems.push(new BattleItem(_loc1_,m_mainView["fla_mcItem" + _loc1_]));
            _loc1_++;
         }
         updateData();
      }
      
      public function updateData() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_vecItems[_loc1_].updateData();
            _loc1_++;
         }
      }
   }
}

