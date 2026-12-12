package ui.adventure
{
   import control.load.ResetBitmap;
   import data.Adventure.AdventureData;
   import flash.display.MovieClip;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.core.IDataRenderer;
   import wx.core.ISelectable;
   
   public class AdventureSlot extends F_displayPlugin implements ISelectable, IDataRenderer
   {
      
      private var m_backGround:MovieClip;
      
      private var m_selectEffStory1:F_button;
      
      private var m_selectEffRisk:F_button;
      
      private var m_levelStory:F_label;
      
      private var m_levelRisk:F_label;
      
      private var m_typeStory:F_label;
      
      private var m_typeRisk:F_label;
      
      private var m_selected:Boolean;
      
      private var m_data:AdventureData;
      
      private var m_bitmapGold:ResetBitmap;
      
      private var m_selectEffStory2:F_button;
      
      public function AdventureSlot(param1:MovieClip)
      {
         super(param1);
         m_backGround = param1;
         initUI();
      }
      
      protected function initUI() : void
      {
         m_levelRisk = new F_label(m_backGround["fla_txtLevelRisk"]);
         m_typeRisk = new F_label(m_backGround["fla_txtTypeRisk"]);
         m_selectEffRisk = new F_button(m_backGround["fla_btnSelectRisk"]);
         m_levelStory = new F_label(m_backGround["fla_txtLevelStory"]);
         m_typeStory = new F_label(m_backGround["fla_txtTypeStory"]);
         m_selectEffStory1 = new F_button(m_backGround["fla_btnSelectStory1"]);
         m_selectEffStory2 = new F_button(m_backGround["fla_btnSelectStory2"]);
         m_bitmapGold = new ResetBitmap();
         m_bitmapGold.x = 47;
         m_bitmapGold.y = 47;
         m_bitmapGold.scaleX = 0.5;
         m_bitmapGold.scaleY = 0.5;
         (m_displayObject as MovieClip).addChild(m_bitmapGold);
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set data(param1:Object) : void
      {
         m_data = param1 as AdventureData;
         if(!m_data)
         {
            m_backGround.visible = false;
            return;
         }
         m_backGround.visible = true;
         if(!m_data.enabled)
         {
            m_backGround.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_backGround.filters = null;
         }
         m_typeStory.visible = false;
         m_typeRisk.visible = false;
         m_selectEffStory1.visible = false;
         m_selectEffStory2.visible = false;
         m_selectEffRisk.visible = false;
         m_levelStory.visible = false;
         m_levelRisk.visible = false;
         if(m_data.id % 10 == 1)
         {
            m_typeStory.visible = true;
            m_typeRisk.visible = false;
            switch(AdventureMapContorl.ADVENTURE_MAP_TYPE - 6)
            {
               case 0:
                  m_selectEffStory2.visible = true;
                  break;
               default:
                  m_selectEffStory1.visible = true;
            }
            m_selectEffRisk.visible = false;
            m_levelStory.visible = true;
            m_levelRisk.visible = false;
            m_levelStory.text = "Lv" + m_data.Level.toString();
         }
         else
         {
            m_typeStory.visible = false;
            m_typeRisk.visible = true;
            m_selectEffStory1.visible = false;
            m_selectEffStory2.visible = false;
            m_selectEffRisk.visible = true;
            m_levelStory.visible = false;
            m_levelRisk.visible = true;
            m_levelRisk.text = "Lv" + m_data.Level.toString();
         }
         if(m_data.passGold > 0 && m_data.clearStatus == false)
         {
            m_bitmapGold.getBitmapDataByStr("SJ_Shipping_Hint_Gold");
         }
         else
         {
            m_bitmapGold.bitmapData = null;
         }
      }
      
      public function get data() : Object
      {
         return m_data;
      }
      
      public function set selected(param1:Boolean) : void
      {
         if(!m_data)
         {
            m_selectEffStory1.selected = false;
            m_selectEffStory2.selected = false;
            m_selectEffRisk.selected = false;
            return;
         }
         m_selected = param1;
         m_selectEffStory1.selected = m_selected;
         m_selectEffRisk.selected = m_selected;
         switch(AdventureMapContorl.ADVENTURE_MAP_TYPE - 6)
         {
            case 0:
               m_selectEffStory2.selected = m_selected;
               break;
            default:
               m_selectEffStory1.selected = m_selected;
         }
      }
   }
}

