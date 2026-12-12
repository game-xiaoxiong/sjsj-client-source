package func.kingdom.ui.building
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.events.Event;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import uiComponent.movieClip.F_page;
   
   public class BuildingPanelFoodOrStone extends BaseBuildingPanel implements ITween
   {
      
      protected var m_fieldVec:Vector.<FieldItem>;
      
      protected var m_onePage:int;
      
      protected var m_page:F_page;
      
      public function BuildingPanelFoodOrStone(param1:int, param2:MovieClip = null)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         super.initName();
         var _loc1_:int = 1;
         m_fieldVec = new Vector.<FieldItem>();
         while(m_mainView["fla_mcField" + _loc1_])
         {
            m_fieldVec.push(new FieldItem(m_mainView["fla_mcField" + _loc1_],this.m_buildingId));
            _loc1_++;
         }
         m_onePage = m_fieldVec.length;
         m_page = new F_page(m_mainView["fla_mcPage"]);
         m_page.addEventListener("change",onPageChange);
      }
      
      protected function onPageChange(param1:Event) : void
      {
         this.update();
      }
      
      override public function show() : void
      {
         super.show();
         TweenControl.getInstance().addTween(this);
      }
      
      override public function hide() : void
      {
         super.hide();
         TweenControl.getInstance().removeTween(this);
      }
      
      override public function update(param1:int = 0) : void
      {
         var _loc5_:int = 0;
         if(!this.m_loadCompleted || !this.isPopUp)
         {
            return;
         }
         super.update(param1);
         var _loc2_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(this.m_buildingId) as AbsBuildingData;
         var _loc4_:int = _loc2_.seedHole;
         this.m_total = _loc2_.seedHole;
         if(_loc4_ > this.m_onePage)
         {
            this.m_page.visible = true;
            this.m_page.maxPage = (_loc4_ + this.m_onePage - 1) / this.m_onePage;
            _loc5_ = int(this.m_page.currentPage);
         }
         else
         {
            this.m_page.visible = false;
            _loc5_ = 1;
         }
         this.m_currentPage = _loc5_;
         var _loc6_:int = 1 + (_loc5_ - 1) * this.m_onePage;
         for each(var _loc3_:FieldItem in m_fieldVec)
         {
            _loc3_.update(_loc6_);
            _loc6_++;
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:FieldItem in m_fieldVec)
         {
            _loc2_.refresh(param1);
         }
      }
   }
}

