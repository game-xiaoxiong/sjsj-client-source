package newFunc.worldTreasure
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.SoulAvatarData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class SkillSelectGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtDesc:F_label;
      
      private var m_mcSelect:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      private var m_index:int;
      
      private var m_skillData:SkillData;
      
      private var m_isSelect:Boolean;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      public function SkillSelectGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtName = new F_label(m_content["fla_mcSkillName"]);
         m_txtDesc = new F_label(m_content["fla_mcSkillDesc"]);
         m_mcSelect = m_content["fla_mcSelect"] as MovieClip;
         m_mcSelect.visible = false;
         m_soulAvatar = new ResetBitmap();
         m_mcAvatarHolder = this.m_content["fla_mcAvatarHolder"] as MovieClip;
         m_mcAvatarHolder.addChild(this.m_soulAvatar);
         this.m_content.addEventListener("click",onMouseClick);
         this.m_content.addEventListener("mouseOut",onMouseOut);
         this.m_content.addEventListener("mouseOver",onMouseOver);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         WorldTreasureControl.getInstance().selectSkill(this.m_skillData.id,this.m_index);
      }
      
      public function showSelect(param1:int) : void
      {
         this.m_isSelect = this.m_skillData.id == param1;
         this.m_mcSelect.visible = this.m_skillData.id == param1;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(!this.m_isSelect)
         {
            this.m_mcSelect.visible = false;
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.m_mcSelect.visible = true;
      }
      
      public function setData(param1:Array) : void
      {
         var _loc2_:SoulAvatarData = null;
         m_skillData = GameData.g_skillAll.getSkill(param1[0]);
         if(m_skillData)
         {
            this.m_txtName.text = this.m_skillData.name;
            if(this.m_skillData.learnItem != null)
            {
               this.m_txtDesc.htmlText = this.m_skillData.learnItem.skillDesc;
            }
            else
            {
               this.m_txtDesc.htmlText = this.m_skillData.name;
            }
            _loc2_ = DataSoulAvatarControl.getInstance().getSoulAvata(param1[1]);
            if(_loc2_)
            {
               m_soulAvatar.getBitmapDataByStr(_loc2_.circleBattleAvatar,15);
            }
         }
         this.m_mcSelect.visible = false;
      }
   }
}

