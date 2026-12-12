package render.role
{
   import control.IRenderControl;
   import control.load.IBitmapDataHolder;
   import data.ActionData;
   import data.IActionDataHolder;
   import data.IroleData;
   
   public class MonsterDelay extends Monster
   {
      
      public function MonsterDelay(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:IRenderControl)
      {
         super(param1,param2,param3);
         this.select = false;
         this.cacheAsBitmap = true;
      }
      
      override public function reset(param1:IroleData) : void
      {
         if(!m_data || m_data.actID != param1.actID || m_data.classID != param1.classID || m_data.suitBodyId != param1.suitBodyId)
         {
            if(m_data)
            {
               return;
            }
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
         var _loc1_:ActionData = m_actionDataHolder.getMonsterActionData("ACT_monster",m_data.classID,m_data.actID);
         if(_loc1_)
         {
            m_nameHeight = _loc1_.m_nameH;
         }
         m_body.reset(_loc1_);
         lastPlayerActId = m_data.actID;
      }
      
      protected function renderNormal(param1:int) : void
      {
         updateXYH();
         m_shape.graphics.clear();
         renderBuffDown(param1,1,true);
         m_body.render(param1,1);
         renderBuffUp(param1,1,true);
         renderDirection();
      }
   }
}

