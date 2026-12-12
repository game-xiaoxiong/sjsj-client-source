package ui.soul.rebirth.lottery
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_GridPack;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class SoulSealWingExchange
   {
      
      private static const EXCHANGE_NATION_ITME:Array = [0,530007,530005,530006,530008];
      
      private var m_content:MovieClip;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_grid:F_GridPack;
      
      private var m_exchanges:Vector.<F_absGrid>;
      
      private var m_txtMaterial:F_label;
      
      private var m_txtExchange:F_label;
      
      private var m_material:PropBaseData;
      
      private var m_exchange:PropBaseData;
      
      private var m_alert:Boolean;
      
      public function SoulSealWingExchange(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:PropBaseData = null;
         var _loc3_:int = 0;
         m_exchanges = new Vector.<F_absGrid>();
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            _loc2_ = new F_absGrid(_loc3_,m_content["fla_mcItem" + _loc3_]);
            _loc2_.funClcik = OnGridClicked;
            _loc1_ = GameData.g_propList.getProp(EXCHANGE_NATION_ITME[_loc3_]);
            _loc1_.curHeapNum = 8;
            _loc2_.addOrUpdateIcon(_loc1_);
            _loc2_.content.filters = ColorTool.FILTER_GREY_COLOR;
            m_exchanges.push(_loc2_);
            _loc3_++;
         }
         m_grid = new F_GridPack(0,m_content["fla_mcMaterial"]);
         m_grid.lock = false;
         m_btnExchange = m_content["fla_btnExchange"];
         m_btnExchange.addEventListener("click",onExchange);
         m_txtMaterial = new F_label(m_content["fla_txtMaterial"]);
         m_txtExchange = new F_label(m_content["fla_txtExchange"]);
         setMaterialName();
         setExchangeName();
      }
      
      public function updateMaterial(param1:PropBaseData) : void
      {
         m_material = param1;
         m_grid.addOrUpdateIcon(param1);
         setMaterialName();
      }
      
      private function setMaterialName() : void
      {
         if(m_material)
         {
            m_txtMaterial.text = m_material.name;
         }
         else
         {
            m_txtMaterial.text = "背包中选择兑换材料";
         }
      }
      
      private function setExchangeName() : void
      {
         if(m_exchange)
         {
            m_txtExchange.text = m_exchange.name;
         }
         else
         {
            m_txtExchange.text = "点击选择需要兑换的令牌";
         }
      }
      
      private function OnGridClicked(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            m_exchanges[_loc3_ - 1].setUnSelectEffect();
            m_exchanges[_loc3_ - 1].content.filters = ColorTool.FILTER_GREY_COLOR;
            _loc3_++;
         }
         m_exchanges[param1 - 1].setSelectEffect();
         m_exchanges[param1 - 1].content.filters = null;
         m_exchange = GameData.g_propList.getProp(EXCHANGE_NATION_ITME[param1]);
         setExchangeName();
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(!m_material)
         {
            PromptControl.getInstance().autoDestroyText("未选择兑换材料");
            return;
         }
         if(!m_exchange)
         {
            PromptControl.getInstance().autoDestroyText("未选择需要兑换的令牌");
            return;
         }
         if(!m_alert)
         {
            _loc3_ = "确认消耗1个" + m_material.name + "兑换8个" + m_exchange.name + "吗？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
            _loc2_.yesLabel = "确认";
            _loc2_.noLabel = "取消";
            _loc2_.checkLabel = "本次登录不再提示";
            _loc2_.checkBoxCallBack = onCheckBoxCallBack;
            _loc2_.yesCallBack = doExchange;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            doExchange();
         }
      }
      
      private function doExchange() : void
      {
         Send.sendSoulSealExchange(0,2,m_material.id,m_exchange.id);
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         m_alert = param1;
      }
      
      public function Update() : void
      {
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

