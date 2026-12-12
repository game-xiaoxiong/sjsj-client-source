package ui.newSoulSkill.Wish
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.newSoulSkill.EnhanceDictIcon;
   import ui.newSoulSkill.SoulSkillControl;
   
   public class SoulSkillEnhanceWishSet
   {
      
      private var m_content:MovieClip;
      
      private var m_currentIndex:int;
      
      private var m_isShow:Boolean;
      
      private var m_btnWish:MovieClip;
      
      private var m_star:MovieClip;
      
      private var m_effect:MovieClip;
      
      private var m_avatar:MovieClip;
      
      private var m_enhanceIcon:EnhanceDictIcon;
      
      private var m_data1:Array;
      
      private var m_data2:Array;
      
      public function SoulSkillEnhanceWishSet(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_currentIndex = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_btnWish = m_content["fla_btnWish"];
         m_btnWish.gotoAndStop(1);
         m_star = m_content["fla_mcAvatarStar"];
         m_star.gotoAndStop(1);
         m_star.visible = false;
         m_effect = m_content["fla_mcAvatarEffect"];
         m_effect.gotoAndStop(5);
         m_effect.visible = false;
         m_avatar = m_content["fla_mcAvatarHolder"];
         m_avatar.x = 3;
         m_avatar.y = 6;
         m_enhanceIcon = new EnhanceDictIcon();
         m_avatar.addChild(m_enhanceIcon);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_content.addEventListener("click",onOpenWish);
         m_content.buttonMode = true;
         m_content.visible = false;
      }
      
      private function onOpenWish(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(m_currentIndex == 1)
         {
            _loc2_ = m_currentIndex;
         }
         else
         {
            _loc2_ = 2;
         }
         SoulSkillControl.getInstance().openWishPanel(_loc2_);
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         _loc3_ = 0;
         _loc1_ = 0;
         _loc2_ = 0;
         _loc4_ = null;
         if(!m_content)
         {
            return;
         }
         m_content.visible = m_isShow;
         m_data1 = [];
         m_data2 = [];
         m_star.gotoAndStop(1);
         m_star.visible = false;
         m_effect.visible = false;
         m_enhanceIcon.clear();
         if(m_currentIndex == 1)
         {
            m_data1 = SoulSkillControl.getInstance().m_xingYuanWishList1;
            if(m_data1.length > 0 && m_data1[0] != 0)
            {
               m_star.gotoAndStop(3);
               m_star.visible = true;
               m_effect.visible = true;
               _loc3_ = int(m_data1[0]);
               _loc1_ = 7;
               _loc2_ = int(m_data1[1]);
               _loc4_ = [_loc3_,_loc1_,_loc2_];
               m_enhanceIcon.update(_loc4_,3);
            }
         }
         else
         {
            m_data2 = SoulSkillControl.getInstance().m_xingYuanWishList2;
            if(m_data2.length > 0 && m_data2[0] != 0)
            {
               m_star.gotoAndStop(3);
               m_star.visible = true;
               m_effect.visible = true;
               _loc3_ = int(m_data2[0]);
               _loc1_ = 7;
               _loc2_ = int(m_data2[1]);
               _loc4_ = [_loc3_,_loc1_,_loc2_];
               m_enhanceIcon.update(_loc4_,3);
            }
         }
      }
      
      public function setData(param1:int, param2:Boolean) : void
      {
         m_currentIndex = param1;
         m_isShow = param2;
         this.update();
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_btnWish.gotoAndStop(2);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_btnWish.gotoAndStop(1);
      }
   }
}

