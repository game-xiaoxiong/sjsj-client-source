package render.role
{
   import cfg.staticCFG;
   import control.IRenderControl;
   import control.load.IBitmapDataHolder;
   import data.ActionData;
   import data.IActionDataHolder;
   import data.IroleData;
   
   public class Monster4Story extends Monster
   {
      
      private var hasDestroy:Boolean;
      
      public function Monster4Story(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:IRenderControl)
      {
         super(param1,param2,param3);
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.select = false;
      }
      
      override public function reset(param1:IroleData) : void
      {
         if(m_data != param1)
         {
            m_data = param1;
         }
         this.resetData();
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
         resetWeapon();
         resetWeaponEff();
      }
      
      protected function renderNormal(param1:int) : void
      {
         updateXYH();
         m_shape.graphics.clear();
         renderShadow(param1,1,true);
         m_body.render(param1,1);
         m_weapon.render(param1,1);
         m_weaponEff.render(param1,1);
         renderName();
         renderDirection();
      }
      
      override public function destroy() : void
      {
         hasDestroy = true;
         super.destroy();
         if(this.parent)
         {
            this.parent.removeChild(this);
         }
         staticCFG.popSpriteList(this);
      }
   }
}

