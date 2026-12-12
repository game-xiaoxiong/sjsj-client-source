package newFunc.worldTreasure
{
   import control.data.DataSkillControl;
   import data.BuffData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.movieClip.F_soulFrame;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class BuffSelectGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtDesc:F_label;
      
      private var m_mcAvatar:MovieClip;
      
      private var m_avatar:F_soulFrame;
      
      private var m_mcSelect:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      private var m_index:int;
      
      private var m_buffData:BuffData;
      
      private var m_isSelect:Boolean;
      
      public function BuffSelectGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtDesc = new F_label(m_content["fla_txtDesc"]);
         m_mcBg = m_content["fla_mcBg"] as MovieClip;
         m_mcBg.gotoAndStop(1);
         m_mcSelect = m_content["fla_mcSelect"] as MovieClip;
         m_mcSelect.visible = false;
         m_mcAvatar = m_content["fla_mcAvatarHolder"] as MovieClip;
         m_avatar = new F_soulFrame(m_mcAvatar,true);
         this.m_content.addEventListener("click",onMouseClick);
         this.m_content.addEventListener("mouseOut",onMouseOut);
         this.m_content.addEventListener("mouseOver",onMouseOver);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         WorldTreasureControl.getInstance().selectBuff(this.m_buffData.id,this.m_index);
      }
      
      public function showSelect(param1:int) : void
      {
         this.m_isSelect = this.m_buffData.id == param1;
         this.m_mcSelect.visible = this.m_buffData.id == param1;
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
      
      public function setData(param1:int) : void
      {
         m_buffData = DataSkillControl.getInstance().readBuffCFG(param1);
         if(m_buffData)
         {
            this.m_mcBg.gotoAndStop(this.m_buffData.buffLvl);
            this.m_txtDesc.text = this.m_buffData.desc;
            this.m_txtName.text = this.m_buffData.buffTitle;
            m_avatar.setAvatar(this.m_buffData.bigIcon);
         }
         this.m_mcSelect.visible = false;
      }
   }
}

