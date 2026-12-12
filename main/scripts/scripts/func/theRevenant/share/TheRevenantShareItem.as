package func.theRevenant.share
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.theRevenant.TheRevenantControl;
   import utils.ColorTool;
   
   public class TheRevenantShareItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_txtName:TextField;
      
      private var m_mcHelped:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_txtValue:TextField;
      
      private var m_txtCount:TextField;
      
      private var m_data:Array;
      
      public function TheRevenantShareItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_txtName = m_content["fla_txtName"];
         m_mcHelped = m_content["fla_mcHelped"];
         m_mcHelped.visible = false;
         m_mcSelect = m_content["fla_mcSelect"];
         m_mcSelect.gotoAndStop(1);
         m_txtValue = m_content["fla_mcValue"];
         m_mcAvatarHolder = m_content["fla_mcHead"];
         m_mcAvatarHolder.visible = false;
         m_mcAvatarHolder.gotoAndStop(1);
         m_content.addEventListener("click",onClick);
         m_content.visible = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         TheRevenantControl.getInstance().setSelectId(m_data[0]);
      }
      
      public function update(param1:Array) : void
      {
         m_txtValue.text = 0;
         if(param1 != null)
         {
            m_data = param1;
            m_txtValue.text = param1[1];
            m_txtName.text = param1[2];
            m_mcHelped.visible = param1[5] >= 1;
            if(param1[4] == 1)
            {
               m_mcAvatarHolder.filters = null;
            }
            else
            {
               m_mcAvatarHolder.filters = ColorTool.FILTER_GREY_COLOR;
            }
            if(TheRevenantControl.getInstance()._selectId == param1[0])
            {
               m_mcSelect.gotoAndStop(2);
            }
            else
            {
               m_mcSelect.gotoAndStop(1);
            }
            m_mcAvatarHolder.gotoAndStop(param1[3]);
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
         m_mcAvatarHolder.visible = param1 != null;
      }
   }
}

