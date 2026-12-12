package func.kingdom.ui.seedChoose
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import func.kingdom.data.FarmData;
   import func.kingdom.data.KingdomDataControl;
   import uiComponent.movieClip.F_page;
   import uiComponent.window.F_window;
   
   public class SeedChoosePanel extends F_window
   {
      
      private static const SEED_COUNT:int = 4;
      
      private var m_page:F_page;
      
      private var m_seedVec:Vector.<SeedChooseItem>;
      
      private var m_type:int;
      
      private var m_grid:int;
      
      public function SeedChoosePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["KingdomLevel"];
      }
      
      override public function show() : void
      {
         super.show();
         this.update();
      }
      
      public function setTypeAndGrid(param1:int, param2:int) : void
      {
         this.m_type = param1;
         this.m_grid = param2;
         this.update();
      }
      
      public function get type() : int
      {
         return this.m_type;
      }
      
      public function get grid() : int
      {
         return this.m_grid;
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_ChooseSeed_Mc") as MovieClip;
         this.x = (1000 - m_mainView.width) / 2 + 50;
         this.y = (560 - m_mainView.height) / 2;
         m_seedVec = new Vector.<SeedChooseItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_seedVec.push(new SeedChooseItem(m_mainView["fla_mcSeed" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_page = new F_page(m_mainView["fla_mcPage"] as MovieClip);
         m_page.maxPage = 1;
         m_page.addEventListener("change",onPageChange);
         super.createChildren();
         this.update();
      }
      
      private function onPageChange(param1:Event) : void
      {
         this.update();
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         if(!this.m_loadCompleted)
         {
            return;
         }
         if(!this.isPopUp)
         {
            return;
         }
         var _loc2_:Vector.<FarmData> = KingdomDataControl.getInstance().getFarmDataListByBuilding(this.m_type);
         var _loc3_:int = 0;
         if(_loc2_)
         {
            _loc3_ = int(_loc2_.length);
         }
         var _loc1_:int = (_loc3_ + 4 - 1) / 4;
         this.m_page.maxPage = _loc1_;
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            this.m_seedVec[_loc4_].update(this.m_type,(m_page.currentPage - 1) * 4 + _loc4_ + 1);
            _loc4_++;
         }
      }
   }
}

