package ui.achieve.base
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   
   public class AchieveMedRender extends F_displayPlugin
   {
      
      private var m_view:MovieClip;
      
      private var m_mask1:MovieClip;
      
      private var m_mask2:MovieClip;
      
      private var m_nam:F_label;
      
      private var m_des:F_label;
      
      private var m_pro:F_label;
      
      private var m_deg:F_label;
      
      public function AchieveMedRender(param1:MovieClip)
      {
         super(param1);
         m_view = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_nam = new F_label(m_view["fla_textN0"]);
         m_des = new F_label(m_view["fla_textD0"]);
         m_pro = new F_label(m_view["fla_textP0"]);
         m_deg = new F_label(m_view["fla_textH0"]);
      }
      
      public function openInit() : void
      {
         initListener();
         initBackGround();
      }
      
      private function initBackGround() : void
      {
      }
      
      private function initListener() : void
      {
      }
      
      private function removeListener() : void
      {
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
      }
      
      public function updateMedInfo() : void
      {
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            destroy();
         }
      }
      
      public function updateData(param1:Array) : void
      {
         if(!param1)
         {
            m_nam.text = "";
            m_des.text = "";
            m_pro.text = "";
            m_deg.text = "";
         }
         else
         {
            m_nam.text = param1[0];
            m_des.text = param1[1];
            if(param1[3] >= param1[2])
            {
               m_pro.text = "已达成";
               m_pro.textField.textColor = 3394560;
            }
            else
            {
               m_pro.text = param1[3].toString() + "/" + param1[2].toString();
               m_pro.textField.textColor = 9791301;
            }
            m_deg.text = "+ " + param1[4].toString();
         }
      }
      
      public function set selected(param1:Boolean) : void
      {
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListener();
      }
   }
}

