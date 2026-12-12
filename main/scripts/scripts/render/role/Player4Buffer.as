package render.role
{
   import cfg.staticCFG;
   import control.IRenderControl;
   import control.load.IBitmapDataHolder;
   import data.ActionData;
   import data.GameData;
   import data.IActionDataHolder;
   import data.PlayerData;
   import flash.filters.ColorMatrixFilter;
   import render.IRenderItem;
   
   public final class Player4Buffer extends Player implements IRenderItem
   {
      
      private static const m_filter:ColorMatrixFilter = new ColorMatrixFilter([0,0,0,0,102,0,0,0,0,102,0,0,0,0,255,0,0,0,1,0]);
      
      private static const filter_list:Array = [new ColorMatrixFilter([0,0,0,0,135,0,0,0,0,206,0,0,0,0,250,0,0,0,1,0])];
      
      public function Player4Buffer(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:IRenderControl, param4:Array = null)
      {
         super(param1,param2,param3);
         var _loc5_:Array = [m_filter];
         if(param4)
         {
            _loc5_ = [new ColorMatrixFilter(param4)];
         }
         this.filters = _loc5_;
         select = false;
         this.cacheAsBitmap = true;
      }
      
      override protected function isShowPlayer() : Boolean
      {
         if(m_data.id == GameData.g_id)
         {
            return true;
         }
         if(staticCFG.GameArea == 1)
         {
            if(staticCFG.bPlayerShow)
            {
               return true;
            }
            return false;
         }
         return true;
      }
      
      override public function reset(param1:PlayerData) : void
      {
         if(!m_data || m_data.actID != param1.actID || m_data.classID != param1.classID || m_data.suitBodyId != param1.suitBodyId)
         {
            m_data = param1;
            this.resetData();
         }
         else
         {
            m_data = param1;
         }
      }
      
      override public function refresh(param1:int) : void
      {
         renderNormal(param1);
      }
      
      protected function resetData() : void
      {
         var _loc1_:ActionData = m_actionDataHolder.getPlayerActionData("ACT_body",m_data.classID,m_data.suitBodyId,m_data.actID);
         if(_loc1_)
         {
            m_nameHeight = _loc1_.m_nameH;
         }
         m_body.reset(_loc1_);
         m_effect.reset(m_actionDataHolder.getActionData("ACT_effect",m_data.classID,m_data.actID));
         m_cellGroup.reset();
         m_lastPlayerActId = m_data.actID;
      }
      
      override protected function renderNormal(param1:int) : void
      {
         updateXYH();
         m_shape.graphics.clear();
         var _loc2_:Boolean = this.isShowPlayer();
         renderBuffDown(param1,_loc2_);
         m_body.render(param1,1,_loc2_);
         m_effect.render(param1,1,_loc2_);
         renderBuffUp(param1,_loc2_);
         renderDirection();
      }
      
      override public function get complete() : Boolean
      {
         return false;
      }
      
      override public function updateNameAndTitle() : void
      {
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

