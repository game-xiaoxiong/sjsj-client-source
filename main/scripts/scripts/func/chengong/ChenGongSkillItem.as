package func.chengong
{
   import data.GameData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.TextFieldUtil;
   
   public class ChenGongSkillItem
   {
      
      private var m_mcItem:MovieClip;
      
      private var m_iIndex:int;
      
      private var m_grid:F_absGrid;
      
      private var m_txtNum:F_label;
      
      private var m_iNum:int;
      
      private var m_tf:TextField;
      
      public function ChenGongSkillItem(param1:MovieClip, param2:int)
      {
         super();
         m_mcItem = param1;
         m_iIndex = param2;
         initSkillItem();
      }
      
      private function initSkillItem() : void
      {
         m_grid = new F_absGrid(0,m_mcItem["fla_mcSkillGrid"]);
         var _loc1_:int = ChenGongController.instance.getSkillIdByIndex(m_iIndex);
         var _loc2_:SkillData = GameData.g_skillAll.getSkill(_loc1_);
         m_grid.addOrUpdateIcon(_loc2_);
         m_grid.addEventListener("click",onClick);
         m_txtNum = new F_label(m_mcItem["fla_txtStarNum"]);
         var _loc3_:Array = _loc2_.learnItem.needExp;
         if(_loc3_ && _loc3_.length >= 2)
         {
            m_iNum = int(_loc3_[1]);
         }
         ChenGongController.instance.arrSkillNeedNum.push(m_iNum);
         m_txtNum.text = m_iNum.toString();
         m_tf = TextFieldUtil.getCenterTextField(16711680,12);
         m_tf.text = "可学习";
         m_tf.x = 8;
         m_tf.y = 22;
         m_tf.mouseEnabled = false;
         m_mcItem.addChild(m_tf);
      }
      
      public function updatSkill() : void
      {
         var _loc3_:Array = null;
         var _loc2_:Array = null;
         var _loc4_:int = ChenGongController.instance.iStarNum;
         if(_loc4_ >= m_iNum)
         {
            m_grid.enabled = true;
            m_tf.visible = true;
         }
         else
         {
            m_grid.enabled = false;
            m_tf.visible = false;
         }
         var _loc1_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         if(m_iIndex == 0)
         {
            _loc3_ = _loc1_.ball.soulBallSkillArr;
            if(int(_loc3_[1] % 10) > 5)
            {
               m_tf.text = "已学习";
            }
         }
         else
         {
            _loc2_ = _loc1_.ball.soulBallActiveSkill;
            if(int(_loc2_[m_iIndex - 1] % 10) > 5)
            {
               m_tf.text = "已学习";
            }
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc6_:Array = null;
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc7_:int = ChenGongController.instance.iStarNum;
         if(GameData.me.soulID != 10083)
         {
            PromptControl.getInstance().autoDestroyText("你还没出战陈宫哦，出战后再来学习技能吧");
            return;
         }
         if(m_iNum > _loc7_)
         {
            PromptControl.getInstance().autoDestroyText("你的雷电之力还没达到能学习该技能哦");
            return;
         }
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         if(m_iIndex == 0)
         {
            _loc6_ = _loc2_.ball.soulBallSkillArr;
            if(int(_loc6_[1] % 10) > 5)
            {
               PromptControl.getInstance().autoDestroyText("已经学习该技能");
               return;
            }
            if(int(_loc6_[1] % 10) < 5)
            {
               PromptControl.getInstance().autoDestroyText("该技能未到达五级");
               return;
            }
         }
         else
         {
            _loc4_ = _loc2_.ball.soulBallActiveSkill;
            if(int(_loc4_[m_iIndex - 1] % 10) > 5)
            {
               PromptControl.getInstance().autoDestroyText("已经学习该技能");
               return;
            }
            if(int(_loc4_[m_iIndex - 1] % 10) < 5)
            {
               PromptControl.getInstance().autoDestroyText("该技能未到达五级");
               return;
            }
         }
         if(m_iIndex == 0)
         {
            _loc3_ = 2;
         }
         else
         {
            _loc3_ = m_iIndex + 7;
         }
         var _loc5_:int = GameData.me.level - (m_iIndex - 1) * 10;
         if(_loc5_ < 0)
         {
            PromptControl.getInstance().autoDestroyText("陈宫" + (m_iIndex - 1) * 10 + "级后才可以学习该技能");
            return;
         }
         SoulSkillControl.getInstance().sendSoulLevelUpSkill(GameData.me.slotID,_loc3_);
         m_tf.text = "已学习";
      }
   }
}

