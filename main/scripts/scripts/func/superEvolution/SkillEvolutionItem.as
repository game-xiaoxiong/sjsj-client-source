package func.superEvolution
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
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
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SkillEvolutionItem
   {
      
      private var m_content:MovieClip;
      
      private var m_btnEvolution:F_button;
      
      private var m_btnAdd:F_button;
      
      private var m_mcSkillIcon:F_absGrid;
      
      private var m_mcShining:MovieClip;
      
      private var m_mcNotOpen:MovieClip;
      
      private var m_mcCost:MovieClip;
      
      private var m_textCost:F_label;
      
      private var m_index:int;
      
      private var m_constArr:Array;
      
      private var m_soulID:int;
      
      private var m_type:int;
      
      public function SkillEvolutionItem(param1:MovieClip, param2:int, param3:int, param4:int)
      {
         super();
         m_index = param2;
         m_soulID = param3;
         m_content = param1;
         m_type = param4;
         m_btnEvolution = new F_button(m_content["fla_btnEvolution"] as SimpleButton);
         m_mcSkillIcon = new F_absGrid(0,m_content["fla_mcSkillIcon"] as MovieClip);
         m_mcShining = m_content["fla_mcShining"] as MovieClip;
         m_mcNotOpen = m_content["fla_mcNotOpen"] as MovieClip;
         m_mcCost = m_content["fla_mcCost"] as MovieClip;
         m_textCost = new F_label(m_mcCost["fla_textCost"] as TextField);
         m_btnEvolution.visible = false;
         m_mcShining.visible = false;
         m_mcShining.stop();
         m_btnAdd = new F_button(m_content["fla_btnAdd"] as SimpleButton);
         m_btnAdd.addEventListener("click",onAdd);
         m_btnAdd.visible = false;
         m_btnEvolution.addEventListener("click",onClick);
      }
      
      public function setData(param1:int, param2:int, param3:Array) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:SkillData = GameData.g_skillAll.getSkill(param1);
         m_constArr = param3;
         m_mcSkillIcon.addOrUpdateIcon(_loc4_);
         switch(param2)
         {
            case 0:
               this.m_mcNotOpen.visible = false;
               m_btnEvolution.visible = false;
               m_btnAdd.visible = false;
               m_mcShining.visible = false;
               m_mcShining.stop();
               m_mcCost.visible = false;
               break;
            case 1:
               this.m_mcNotOpen.visible = false;
               m_mcShining.play();
               m_mcShining.visible = true;
               m_btnEvolution.visible = true;
               m_btnAdd.visible = true;
               m_mcCost.visible = true;
               _loc6_ = SuperEvolutionModule.getInstance().getResById(param3[1]);
               _loc5_ = int(param3[2]);
               m_textCost.text = _loc6_ + "/" + _loc5_;
               break;
            case 2:
               this.m_mcNotOpen.visible = true;
               m_mcShining.stop();
               m_mcShining.visible = false;
               m_btnEvolution.visible = false;
               m_btnAdd.visible = false;
               m_mcCost.visible = false;
         }
      }
      
      public function onClick(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc4_:String = null;
         var _loc6_:PromptMsgCanCallBack = null;
         if(m_constArr)
         {
            _loc3_ = SuperEvolutionModule.getInstance().getResById(m_constArr[1]);
            _loc2_ = int(m_constArr[2]);
            if(_loc2_ > _loc3_)
            {
               _loc5_ = GameData.g_propList.getProp(m_constArr[1]);
               _loc4_ = "技能进化所需的【" + _loc5_.name + "】不足，请前往超进化之路获取！";
               _loc6_ = new PromptMsgCanCallBack(_loc4_,"材料不足",4,goPass);
               PromptWindowControl.getInstance().prompt(_loc6_);
               return;
            }
         }
         SoulSkillControl.getInstance().sendSoulLevelUpSkill(SuperEvolutionModule.getInstance().currentSlotId,m_index + 7);
      }
      
      private function goPass() : void
      {
         SuperEvolutionModule.getInstance().openPassPanel(this.m_soulID);
      }
      
      public function onAdd(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         var _loc3_:int = 0;
         if(m_soulID == 10182)
         {
            switch(m_type - 1)
            {
               case 0:
                  _loc3_ = 2156;
                  break;
               case 1:
                  _loc3_ = 2157;
            }
         }
         if(m_soulID == 10014)
         {
            switch(m_type - 1)
            {
               case 0:
                  _loc3_ = 2539;
                  break;
               case 1:
                  _loc3_ = 2540;
            }
         }
         if(m_soulID == 10405)
         {
            switch(m_type - 1)
            {
               case 0:
                  _loc3_ = 1614;
                  break;
               case 1:
                  _loc3_ = 1615;
            }
         }
         _loc2_ = MallDataControl.getInstance().getMallDataByIndex(_loc3_);
         var _loc4_:PropBaseData = _loc2_.prop;
         ShopControl.getInstance().openBuyWindow(_loc4_,2,0,_loc2_,true);
      }
   }
}

