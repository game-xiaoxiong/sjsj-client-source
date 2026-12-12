package func.desperatePass
{
   import control.data.DataSkillControl;
   import data.AbsIconData;
   import data.BuffData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SkillLvCardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtName:F_label;
      
      private var m_txtDesc:F_label;
      
      private var m_mcNew:MovieClip;
      
      private var m_txtOldLv:TextField;
      
      private var m_txtNewLv:TextField;
      
      private var m_mcGrid:F_absGrid;
      
      private var m_mcBuff:MovieClip;
      
      private var m_mcSkill:MovieClip;
      
      private var m_data:Array;
      
      private var m_id:int;
      
      private var m_buffData:Object;
      
      public function SkillLvCardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtName = new F_label(m_content["fla_mcTitle"]);
         m_txtDesc = new F_label(m_content["fla_mcContent"]);
         m_txtOldLv = m_content["fla_txtOldLv"];
         m_txtNewLv = m_content["fla_txtNewLv"];
         m_mcNew = m_content["fla_mcNew"];
         m_mcNew.visible = false;
         m_mcGrid = new F_absGrid(0,m_content["fla_grid"]);
         m_mcBuff = m_content["fla_mcBuff"];
         m_mcBuff.gotoAndStop(1);
         m_mcBuff.visible = false;
         m_mcSkill = m_content["fla_mcSkill"];
         m_mcSkill.gotoAndStop(1);
         m_content.addEventListener("click",onSelect);
      }
      
      public function setData(param1:Array) : void
      {
         var _loc4_:SkillData = null;
         var _loc5_:BuffData = null;
         m_data = param1;
         m_id = m_data[1];
         var _loc2_:AbsIconData = new AbsIconData();
         if(m_data[0] == 1)
         {
            _loc4_ = DataSkillControl.getInstance().readSimpleSkill(m_id);
            m_txtName.htmlText = _loc4_.name;
            m_txtDesc.htmlText = _loc4_.learnItem.skillDesc;
            _loc2_.icon = _loc4_.icon;
            m_mcSkill.visible = true;
            m_mcBuff.visible = false;
         }
         if(m_data[0] == 2)
         {
            _loc5_ = DataSkillControl.getInstance().readBuffCFG(m_id);
            m_txtName.htmlText = _loc5_.name;
            m_txtDesc.htmlText = _loc5_.desc;
            _loc2_.icon = _loc5_.icon;
            m_mcSkill.visible = false;
            m_mcBuff.visible = true;
         }
         m_mcGrid.addOrUpdateIcon(_loc2_);
         var _loc3_:int = m_id % 10;
         m_txtOldLv.htmlText = "lv." + (_loc3_ - 1);
         m_txtNewLv.htmlText = "lv." + _loc3_;
         m_mcNew.visible = _loc3_ == 1;
      }
      
      private function setNewState1() : Boolean
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Array = DesperatePassControl.getInstance().m_mySkillList;
         if(_loc4_.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc4_.length)
            {
               _loc1_ = m_id / 10;
               _loc2_ = _loc4_[_loc3_] / 10;
               if(_loc1_ == _loc2_)
               {
                  return false;
               }
               _loc3_++;
            }
         }
         return true;
      }
      
      private function setNewState2() : Boolean
      {
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = DesperatePassControl.getInstance().m_myBuffList;
         if(_loc3_.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc1_ = m_id % 10;
               _loc2_ = _loc3_[_loc4_] % 10;
               if(_loc1_ == _loc2_)
               {
                  return false;
               }
               _loc4_++;
            }
         }
         return true;
      }
      
      public function setCardSelectEff(param1:int) : void
      {
         m_mcBuff.gotoAndStop(1);
         m_mcSkill.gotoAndStop(1);
         if(param1 == m_index)
         {
            m_mcBuff.gotoAndStop(2);
            m_mcSkill.gotoAndStop(2);
         }
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         DesperatePassControl.getInstance().setSkillIndex(m_index);
      }
   }
}

