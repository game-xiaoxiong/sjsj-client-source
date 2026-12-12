package func.nation.hall
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class GoldenRankPanel extends F_window
   {
      
      private static const PLAYER_COUNT:int = 4;
      
      private var m_btnClose:F_button;
      
      private var m_playerHonorVec:Vector.<OnePlayerContributeItem>;
      
      public function GoldenRankPanel(param1:MovieClip = null)
      {
         super(param1);
         this.moveable = false;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["NationRankRes"];
      }
      
      override public function show() : void
      {
         super.show();
         this.refresh();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_NationContributeRankGolden_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_btnClose = new F_button(m_mainView["fla_btnClose"] as SimpleButton);
         m_playerHonorVec = new Vector.<OnePlayerContributeItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_playerHonorVec.push(new OnePlayerContributeItem(m_mainView["fla_mcPlayerHonor" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         if(!this.m_loadCompleted)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_playerHonorVec[_loc1_].refresh();
            _loc1_++;
         }
      }
   }
}

