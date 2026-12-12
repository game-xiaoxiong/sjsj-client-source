package ui.newSoulSkill
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class SoulSkillEnhanceDictItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_buttonType:int;
      
      private var m_star:MovieClip;
      
      private var m_effect:MovieClip;
      
      private var m_avatar:MovieClip;
      
      private var m_textName:F_label;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,20,20,6,1,true)];
      
      private var m_enhanceIcon:EnhanceDictIcon;
      
      private var m_data:Object;
      
      private var m_name:String;
      
      private var m_ciTiaoId:int;
      
      public function SoulSkillEnhanceDictItem(param1:MovieClip, param2:*)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_star = m_content["fla_mcAvatarStar"];
         m_star.gotoAndStop(1);
         m_star.visible = false;
         m_effect = m_content["fla_mcAvatarEffect"];
         m_effect.gotoAndStop(1);
         m_avatar = m_content["fla_mcAvatarHolder"];
         m_avatar.x = -3;
         m_avatar.y = -10;
         m_textName = new F_label(m_content["fla_txtName"] as TextField);
         m_enhanceIcon = new EnhanceDictIcon();
         m_avatar.addChild(m_enhanceIcon);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
      }
      
      public function update(param1:Object, param2:int) : void
      {
         if(!m_content)
         {
            return;
         }
         m_data = param1;
         m_buttonType = param2;
         if(param1)
         {
            m_name = param1["Name"];
            m_ciTiaoId = param1["Id"];
            m_textName.text = m_name;
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
         var _loc3_:int = 0;
         switch(m_buttonType - 1)
         {
            case 0:
               _loc3_ = 5;
               break;
            case 1:
               _loc3_ = 4;
               break;
            case 2:
               _loc3_ = 3;
         }
         if(_loc3_ >= 5)
         {
            m_star.visible = true;
         }
         else
         {
            m_star.visible = false;
         }
         var _loc4_:Array = [m_ciTiaoId,_loc3_,100];
         m_effect.gotoAndStop(_loc3_);
         m_enhanceIcon.update(_loc4_,1);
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

