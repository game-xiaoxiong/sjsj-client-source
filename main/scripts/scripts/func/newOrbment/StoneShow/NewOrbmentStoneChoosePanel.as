package func.newOrbment.StoneShow
{
   import cfg.Global;
   import event.ParameterEvent;
   import flash.display.MovieClip;
   import func.newOrbment.NewOrbmentPointItem;
   import func.orbment.OneOrbmentStone;
   import func.orbment.OrbmentConfig;
   import uiComponent.window.F_window;
   
   public class NewOrbmentStoneChoosePanel extends F_window
   {
      
      private var m_stoneShow:NewOrbmentStoneShow;
      
      private var m_pointVec:Vector.<NewOrbmentPointItem>;
      
      public function NewOrbmentStoneChoosePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = false;
         m_barType = 2;
         moveable = true;
         this.layer = 9;
         m_resourceList = ["OrbmentPanel"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.refresh();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_Inlay_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_stoneShow = new NewOrbmentStoneShow(m_mainView["fla_mcStoneShow"] as MovieClip);
         m_pointVec = new Vector.<NewOrbmentPointItem>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_pointVec.push(new NewOrbmentPointItem(m_mainView["fla_mcPoint" + (_loc1_ + 1)]));
            _loc1_++;
         }
         m_stoneShow.addEventListener("SELECT_STONE",onSelectStone);
         resetStonePoint(0);
      }
      
      private function onSelectStone(param1:ParameterEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         this.resetStonePoint(_loc2_);
      }
      
      public function refresh() : void
      {
         if(this.m_stoneShow)
         {
            this.m_stoneShow.refresh();
         }
      }
      
      public function resetStonePoint(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         if(param1 == 0)
         {
            for each(var _loc2_:NewOrbmentPointItem in m_pointVec)
            {
               _loc2_.visible = false;
            }
            return;
         }
         var _loc5_:OneOrbmentStone = OrbmentConfig.getInstance().getStoneById(param1);
         var _loc4_:int = 0;
         _loc6_ = 1;
         while(_loc6_ <= 7)
         {
            _loc3_ = _loc5_.getAttrByColor(_loc6_);
            if(_loc3_ > 0)
            {
               this.m_pointVec[_loc4_].visible = true;
               this.m_pointVec[_loc4_].setTypeAndCount(_loc6_,_loc3_);
               _loc4_++;
            }
            _loc6_++;
         }
         _loc4_;
         while(_loc4_ < 7)
         {
            this.m_pointVec[_loc4_].visible = false;
            _loc4_++;
         }
      }
   }
}

