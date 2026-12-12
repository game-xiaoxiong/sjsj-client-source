package ui.soul.rebirth.lottery
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.awakeWeaponSystem.WeaponMaterialDataControl;
   import net.protocol.soul.Send;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class SoulSealExchangeItem
   {
      
      private var m_content:MovieClip;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_grid:F_absGrid;
      
      private var m_txtNeed:TextField;
      
      private var m_txtItem:TextField;
      
      private var m_exchangeId:int;
      
      private var m_type:int;
      
      private var m_costList:Array;
      
      private var m_canExchange:Boolean;
      
      private var m_costName:String;
      
      public function SoulSealExchangeItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_type = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_btnExchange = m_content["fla_btnExchange"];
         m_txtNeed = m_content["fla_txtNum"];
         m_txtItem = m_content["fla_txtItem"];
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_btnExchange.addEventListener("click",onExchangeClick);
      }
      
      private function onExchangeClick(param1:MouseEvent) : void
      {
         if(!m_canExchange)
         {
            PromptControl.getInstance().autoDestroyText(m_costName + "不足");
            return;
         }
         Send.sendSoulSealExchange(m_exchangeId,m_type,0,0);
      }
      
      public function update(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:String = null;
         if(param1)
         {
            m_exchangeId = int(param1["ExchangeId"]);
            _loc2_ = int(param1["RewardList"]);
            m_grid.addOrUpdateIconByPropId(_loc2_);
            m_costList = StringUtil.extractStringToArray(param1["CostList"],",");
            m_costName = GameData.g_propList.getProp(m_costList[0]).name;
            m_txtItem.text = m_costName + "：";
            _loc4_ = WeaponMaterialDataControl.getInstance().getItemCount(m_costList[0]);
            m_canExchange = _loc4_ >= m_costList[1];
            _loc3_ = "#ffffff";
            if(m_canExchange)
            {
               m_btnExchange.filters = null;
               m_txtNeed.htmlText = StringUtil.format("<font color=\'{0}\'>{1}</font>",_loc3_,m_costList[1]);
            }
            else
            {
               m_btnExchange.filters = ColorTool.FILTER_GREY_COLOR;
               _loc3_ = "#ff0000";
               m_txtNeed.htmlText = StringUtil.format("<font color=\'{0}\'>{1}</font>",_loc3_,m_costList[1]);
            }
            this.m_content.visible = true;
         }
         else
         {
            m_exchangeId = 0;
            this.m_content.visible = false;
         }
      }
   }
}

