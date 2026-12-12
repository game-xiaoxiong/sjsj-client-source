package func.nation.hall
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class NormalRankPanel extends F_window
   {
      
      private static const PLAYER_COUNT:int = 10;
      
      private var m_btnClose:F_button;
      
      private var m_rankItemVec:Vector.<OnePlayerRankItem>;
      
      public function NormalRankPanel(param1:MovieClip = null)
      {
         super(param1);
         this.move(400,80);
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
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_NationRankNormal_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_btnClose = new F_button(m_mainView["fla_btnClose"] as SimpleButton);
         m_rankItemVec = new Vector.<OnePlayerRankItem>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_rankItemVec.push(new OnePlayerRankItem(m_mainView["fla_mcRankItem" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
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
         while(_loc1_ < 10)
         {
            m_rankItemVec[_loc1_].refresh();
            _loc1_++;
         }
      }
   }
}

