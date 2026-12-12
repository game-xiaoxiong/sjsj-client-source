package ui.soul.passiveSkill
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.passiveskill.Send;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class UseSpeedItemGrid extends UIComponent
   {
      
      private var SPEED_ITEM_ID:Array = [0,18304,18303];
      
      private var SPEED_TIPS:Array = ["","加速半小时","加速4小时"];
      
      private var m_view:MovieClip;
      
      private var m_descTxt:F_label;
      
      private var m_nameTxt:F_label;
      
      private var m_mcHoder:F_absGrid;
      
      private var m_useBtn:SimpleButton;
      
      private var m_index:int;
      
      private var m_prop:PropBaseData;
      
      private var m_own:int;
      
      public function UseSpeedItemGrid(param1:MovieClip, param2:int)
      {
         super();
         m_view = param1;
         m_index = param2;
         if(PassiveSkillControl.getInstance().awakeCfg)
         {
            SPEED_ITEM_ID = StringUtil.ToNumberArray(PassiveSkillControl.getInstance().awakeCfg["ReduceCdItem"]);
         }
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_nameTxt = new F_label(m_view["fla_txtName"]);
         m_descTxt = new F_label(m_view["fla_txtDesc"]);
         m_mcHoder = new F_absGrid(1,m_view["fla_mcIconHolder"]);
         m_useBtn = m_view["fla_btnUseSpeed"];
         m_useBtn.addEventListener("click",onUseClick);
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemUpdate);
      }
      
      private function onUseClick(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         var _loc3_:PropBaseData = null;
         if(m_own == 0)
         {
            _loc2_ = MallDataControl.getInstance().getMallDataById(SPEED_ITEM_ID[this.m_index - 1]);
            if(_loc2_ == null)
            {
               PromptControl.getInstance().autoDestroyText("道具不存在");
               return;
            }
            _loc3_ = _loc2_.prop;
            ShopControl.getInstance().openBuyWindow(_loc3_,0,0,_loc2_,true);
            PromptControl.getInstance().autoDestroyText("道具数量不足");
         }
         else
         {
            Send.sendSpeedCDTime(SPEED_ITEM_ID[this.m_index - 1],SoulModel.getInstance().curShowSoul);
         }
      }
      
      public function refresh() : void
      {
         if(PassiveSkillControl.getInstance().awakeCfg)
         {
            SPEED_ITEM_ID = StringUtil.ToNumberArray(PassiveSkillControl.getInstance().awakeCfg["ReduceCdItem"]);
         }
         m_prop = GameData.g_propList.getProp(SPEED_ITEM_ID[this.m_index - 1]);
         m_descTxt.text = SPEED_TIPS[this.m_index];
         m_nameTxt.text = m_prop.name;
         m_mcHoder.addOrUpdateIcon(m_prop);
         onItemUpdate(null);
      }
      
      public function onItemUpdate(param1:LocalEvent) : void
      {
         if(this.m_prop)
         {
            m_own = DataBackpackControl.getInstance().getCountBySubType(SPEED_ITEM_ID[this.m_index - 1]);
            m_prop.curHeapNum = m_own;
            m_mcHoder.addOrUpdateIcon(m_prop);
            if(m_own == 0)
            {
               m_mcHoder.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_mcHoder.content.filters = null;
            }
         }
      }
   }
}

