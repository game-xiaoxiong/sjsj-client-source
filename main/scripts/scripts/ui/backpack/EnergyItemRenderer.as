package ui.backpack
{
   import animation.ITween;
   import control.data.DataBackpackControl;
   import data.AbsIconData;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class EnergyItemRenderer extends F_absGrid implements ITween
   {
      
      protected var m_text:F_label;
      
      protected var m_useBtn:F_button;
      
      protected var m_propData:PropBaseData;
      
      protected var m_iconExp:MovieClip;
      
      public function EnergyItemRenderer(param1:MovieClip)
      {
         super(0,param1);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         m_text = new F_label(m_grid["fla_texNumber"]);
         m_useBtn = new F_button(m_grid["fla_btnUse"]);
         m_iconExp = m_grid["fla_mcExpIcon"];
         m_iconExp.stop();
         m_useBtn.addEventListener("click",onUseBtnClick);
      }
      
      public function updateCurHeapNum(param1:int) : void
      {
         if(!m_propData)
         {
            m_propData = GameData.g_propList.getProp(param1);
         }
         m_propData.curHeapNum = DataBackpackControl.getInstance().getCountBySubType(m_propData.itemId);
         if(m_propData.curHeapNum <= 0)
         {
            m_useBtn.enabled = false;
            m_iconExp.filters = ColorTool.FILTER_GREY_COLOR;
            m_iconHolder.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_useBtn.enabled = true;
            m_iconHolder.filters = [];
            m_iconExp.filters = [];
         }
         m_iconExp.play();
         addOrUpdateIcon(m_propData);
      }
      
      override public function addOrUpdateIcon(param1:AbsIconData, param2:int = 1, param3:Boolean = true) : void
      {
         super.addOrUpdateIcon(param1,param2,param3);
         var _loc5_:String = (m_propData as PropFitData).descString[0];
         var _loc4_:int = int(_loc5_.split(",")[2]);
         if(_loc4_ == 150)
         {
            m_text.text = "5000";
         }
         else
         {
            m_text.text = _loc4_.toString();
         }
      }
      
      public function onUseBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:PropBaseData = DataBackpackControl.getInstance().getPropDataBySubType(m_propData.itemId);
         DataBackpackControl.getInstance().useProp(_loc2_);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(isOccupied())
         {
            if(int(GameData.g_propCool.getValue(m_propData.itemId)) > 0 || int(GameData.g_propCool.getValue("type" + m_propData.coolType)) > 0)
            {
               m_icon.iconCooldown();
            }
            else
            {
               m_icon.iconActivate();
               updateCurHeapNum(0);
            }
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         m_iconExp.stop();
      }
   }
}

