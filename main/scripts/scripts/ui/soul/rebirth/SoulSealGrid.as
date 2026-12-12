package ui.soul.rebirth
{
   import control.load.ResetBitmap;
   import data.GameData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class SoulSealGrid extends UIComponent
   {
      
      private static const LVL_OPEN:Array = [0,60,60,70,80,90,100];
      
      private var m_content:MovieClip;
      
      private var m_idx:int;
      
      private var m_btnSelect:SimpleButton;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_PrepareSoul:MovieClip;
      
      private var m_skill:F_absGrid;
      
      private var m_kGrid:F_absGrid;
      
      private var m_soulData:SoulSlotData;
      
      private var m_soulXmlData:SoulSlotXmlData;
      
      public function SoulSealGrid(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_idx = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:MovieClip = m_content["fla_mcItem"];
         m_btnSelect = _loc1_["fla_btnSelect"] as SimpleButton;
         m_btnSelect.addEventListener("click",onSelectClick);
         m_skill = new F_absGrid(m_idx,m_content["fla_mcSkill"]);
         m_kGrid = new F_absGrid(m_idx,_loc1_);
      }
      
      private function onSelectClick(param1:MouseEvent) : void
      {
         if(!checkOpen())
         {
            PromptControl.getInstance().autoDestroyText("武魂" + LVL_OPEN[this.m_idx] + "级开启封印");
            return;
         }
         SoulControl.getInstance().openSelectSealPanel(m_idx,m_soulXmlData.sealItem);
      }
      
      private function checkOpen() : Boolean
      {
         return m_soulData.ball.soulBallLv >= LVL_OPEN[this.m_idx];
      }
      
      public function setData(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:SkillData = null;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:SkillData = null;
         var _loc6_:int = int(SoulModel.getInstance().curShowSoul.ball.itemId);
         m_btnSelect.visible = param1 == 0;
         m_soulData = SoulModel.getInstance().curShowSoul;
         if(param1 == 1)
         {
            m_skill.content.filters = null;
         }
         else
         {
            m_skill.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         m_kGrid.addOrUpdateIcon(null);
         m_skill.addOrUpdateIcon(null);
         if(m_soulData)
         {
            m_soulXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(m_soulData.ball.itemId);
            if(m_soulXmlData.sealItem > 0)
            {
               if(this.checkOpen())
               {
                  m_kGrid.addOrUpdateIconByPropId(m_soulXmlData.sealItem);
               }
               if(this.m_idx == 1)
               {
                  _loc2_ = int(SoulModel.getInstance().curShowSoul.ball.soulBallSkillArr[1]);
               }
               else
               {
                  _loc2_ = int(SoulModel.getInstance().curShowSoul.ball.soulBallActiveSkill[this.m_idx - 2]);
               }
               _loc3_ = GameData.g_skillAll.getSkill(_loc2_);
               _loc8_ = 0;
               _loc5_ = 0;
               _loc4_ = 6;
               if(_loc3_)
               {
                  _loc8_ = int(_loc3_.level);
                  _loc5_ = _loc4_ - _loc8_;
               }
               _loc7_ = GameData.g_skillAll.getSkill(_loc3_.id + _loc5_);
               m_skill.addOrUpdateIcon(_loc7_,6,true);
            }
         }
      }
   }
}

