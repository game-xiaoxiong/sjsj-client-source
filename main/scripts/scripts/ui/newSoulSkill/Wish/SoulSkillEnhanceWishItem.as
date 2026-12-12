package ui.newSoulSkill.Wish
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import ui.newSoulSkill.EnhanceDictIcon;
   import ui.newSoulSkill.SoulSkillControl;
   import uiComponent.text.F_label;
   
   public class SoulSkillEnhanceWishItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_checkboxGroup:MovieClip;
      
      private var m_selectBoxIndex:int;
      
      private var m_normal:MovieClip;
      
      private var m_select:MovieClip;
      
      private var m_effect:MovieClip;
      
      private var m_avatar:MovieClip;
      
      private var m_textName:F_label;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,20,20,6,1,true)];
      
      private var m_enhanceIcon:EnhanceDictIcon;
      
      private var m_data:Object;
      
      private var m_name:String;
      
      private var m_ciTiaoId:int;
      
      public function SoulSkillEnhanceWishItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_effect = m_content["fla_mcAvatarEffect"];
         m_effect.gotoAndStop(1);
         m_avatar = m_content["fla_mcAvatarHolder"];
         m_avatar.x = 3;
         m_avatar.y = 6;
         m_textName = new F_label(m_content["fla_txtName"] as TextField);
         m_textName.text = "";
         m_enhanceIcon = new EnhanceDictIcon();
         m_avatar.addChild(m_enhanceIcon);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_content.buttonMode = true;
         m_checkboxGroup = m_content["fla_checkBox"] as MovieClip;
         m_content.addEventListener("click",onSelect);
         m_normal = m_checkboxGroup["normal"];
         m_normal.visible = true;
         m_select = m_checkboxGroup["select"];
         m_select.visible = false;
         m_selectBoxIndex = 0;
      }
      
      public function update(param1:Object, param2:int) : void
      {
         var _loc4_:Boolean = false;
         if(!m_content)
         {
            return;
         }
         m_data = param1;
         m_content.visible = param1 != null;
         m_name = param1["Name"];
         m_ciTiaoId = param1["Id"];
         m_textName.text = m_name;
         var _loc3_:int = 7;
         var _loc5_:Array = [m_ciTiaoId,_loc3_,100];
         var _loc6_:Array = [];
         m_effect.gotoAndStop(_loc3_);
         m_enhanceIcon.update(_loc5_,6);
         if(param2 == 1)
         {
            _loc6_ = SoulSkillControl.getInstance().m_xingYuanWishList1;
         }
         else
         {
            _loc6_ = SoulSkillControl.getInstance().m_xingYuanWishList2;
         }
         _loc4_ = SoulSkillControl.getInstance().m_xingYuanSelectIndex == m_index;
         if(m_ciTiaoId == _loc6_[0])
         {
            SoulSkillControl.getInstance().m_ciTiaoSetIndex = m_index;
            if(SoulSkillControl.getInstance().m_xingYuanSelectIndex > 0)
            {
               m_select.visible = _loc4_;
               m_normal.visible = !_loc4_;
            }
            else
            {
               m_select.visible = true;
               m_normal.visible = false;
            }
         }
         else if(SoulSkillControl.getInstance().m_selectBox[m_index - 1])
         {
            m_select.visible = true;
            m_normal.visible = false;
         }
         else
         {
            m_select.visible = false;
            m_normal.visible = true;
         }
      }
      
      public function resetDate() : void
      {
         m_selectBoxIndex = 0;
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         m_selectBoxIndex = !m_selectBoxIndex;
         SoulSkillControl.getInstance().m_selectBox = [0,0,0,0,0,0,0,0];
         SoulSkillControl.getInstance().m_selectBox[m_index - 1] = m_selectBoxIndex;
         if(m_selectBoxIndex == 1)
         {
            SoulSkillControl.getInstance().setXingYuanSelectIndex(m_index);
         }
         else
         {
            SoulSkillControl.getInstance().setXingYuanSelectIndex(0);
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_effect.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_effect.filters = [];
      }
   }
}

