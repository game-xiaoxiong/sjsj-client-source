package ui.newSoulSkill.forbidden
{
   import control.JumpToModuleControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.newSoulSkill.SoulSkillControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class OneForbiddenSkill
   {
      
      private var m_content:MovieClip;
      
      private var m_id:int;
      
      private var m_status:int;
      
      private var m_btnSkillChange:F_button;
      
      private var m_textSkillName:F_label;
      
      private var m_textSkillLevel:F_label;
      
      private var m_mcSkillIcon:F_absGrid;
      
      private var m_mcSoulIcon:F_absGrid;
      
      private var m_skillData:ForbiddenSkill;
      
      public function OneForbiddenSkill(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_id = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_btnSkillChange = new F_button(m_content["fla_btnSkillChange"] as SimpleButton);
         m_textSkillName = new F_label(m_content["fla_textSkillName"] as TextField);
         m_textSkillLevel = new F_label(m_content["fla_textSkillLevel"] as TextField);
         m_mcSkillIcon = new F_absGrid(this.m_id,m_content["fla_mcSkillIcon"] as MovieClip);
         m_mcSoulIcon = new F_absGrid(this.m_id,m_content["fla_mcSoulIcon"] as MovieClip);
         this.initListener();
      }
      
      private function initListener() : void
      {
         this.m_btnSkillChange.addEventListener("click",onSkillChange);
      }
      
      private function onSkillChange(param1:MouseEvent) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc4_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         switch(m_status)
         {
            case 0:
            case 1:
               ForbiddenSkillControl.getInstance().chooseSoul(m_skillData.soulID);
               break;
            case 2:
               _loc3_ = GameData.g_propList.getProp(m_skillData.soulID);
               _loc4_ = "你的禁武魂已经拥有【" + _loc3_.name + "】的技能了。";
               _loc2_ = new PromptMsgCanCallBack(_loc4_,"系统提示",1);
               PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      private function goPalace() : void
      {
         ForbiddenSkillControl.getInstance().closePanelList();
         SoulSkillControl.getInstance().closePanel();
         JumpToModuleControl.jumpToHunterForbidden(m_skillData.soulID);
      }
      
      public function resetData(param1:ForbiddenSkill, param2:Object) : void
      {
         if(!param1 || !param2)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         m_skillData = param1;
         var _loc3_:SkillData = GameData.g_skillAll.getSkill(param1.skillList[0]);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:PropBaseData = GameData.g_propList.getProp(param1.soulID);
         if(_loc4_.id == 10154)
         {
            _loc4_.quality = 4;
         }
         m_textSkillName.text = _loc3_.name;
         m_textSkillLevel.text = "Lv.?";
         m_mcSkillIcon.addOrUpdateIcon(_loc3_,6,true);
         m_mcSoulIcon.addOrUpdateIcon(_loc4_);
         if(param2.soulList[param1.soulID] == 1)
         {
            m_mcSkillIcon.enabled = true;
            m_status = 0;
         }
         else
         {
            m_mcSkillIcon.enabled = false;
            m_status = 1;
         }
         if(checkSoulIn(param2.equipList,param1.soulID))
         {
            m_mcSoulIcon.enabled = true;
            m_status = 2;
         }
         else
         {
            m_mcSoulIcon.enabled = false;
         }
      }
      
      private function checkSoulIn(param1:Array, param2:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc6_:PropBaseData = null;
         var _loc5_:Boolean = ForbiddenSkillControl.getInstance().skillSlot != 21;
         for each(var _loc3_:String in param1)
         {
            _loc4_ = param1.indexOf(_loc3_);
            _loc6_ = GameData.g_goodsList.getItem(_loc3_);
            if(_loc6_ && _loc6_.itemId == param2 && (_loc5_ && _loc4_ != 21))
            {
               return true;
            }
         }
         return false;
      }
   }
}

