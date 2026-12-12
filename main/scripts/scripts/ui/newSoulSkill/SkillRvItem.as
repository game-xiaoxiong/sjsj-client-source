package ui.newSoulSkill
{
   import data.GameData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   
   public class SkillRvItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private var m_gridIcon:F_absGrid;
      
      private var m_mcNoData:MovieClip;
      
      private var m_txtName:TextField;
      
      private var m_txtUseRate:TextField;
      
      private var m_data:Array;
      
      public function SkillRvItem(param1:MovieClip, param2:int, param3:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_type = param3;
         initUI();
      }
      
      private function initUI() : void
      {
         m_gridIcon = new F_absGrid(0,m_content["fla_mcSkillIcon"]);
         m_gridIcon.visible = false;
         m_mcNoData = m_content["fla_mcNoData"];
         m_txtName = m_content["fla_txtName"];
         m_txtName.visible = false;
         m_txtUseRate = m_content["fla_txtPercent"];
         m_txtUseRate.visible = false;
      }
      
      public function update(param1:Array) : void
      {
         var _loc2_:SkillData = null;
         if(param1 && int(param1[0]) > 0)
         {
            _loc2_ = GameData.g_skillAll.getSkill(int(param1[0]));
         }
         if(_loc2_)
         {
            m_data = param1;
            m_mcNoData.visible = false;
            m_gridIcon.visible = true;
            m_gridIcon.addOrUpdateIcon(_loc2_,1,true);
            m_txtName.visible = true;
            m_txtName.text = _loc2_.name;
            m_txtUseRate.visible = true;
            m_txtUseRate.text = param1[1] + "%";
         }
         else
         {
            m_data = null;
            m_mcNoData.visible = true;
            m_gridIcon.visible = false;
            m_gridIcon.addOrUpdateIcon(null);
            m_txtName.visible = false;
            m_txtUseRate.visible = false;
         }
      }
   }
}

