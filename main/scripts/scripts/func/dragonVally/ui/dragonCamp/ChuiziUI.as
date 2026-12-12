package func.dragonVally.ui.dragonCamp
{
   import control.HintTextControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.dragonVally.DragonVallyModule;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   
   public class ChuiziUI
   {
      
      private var m_content:MovieClip;
      
      private var m_txtCount:TextField;
      
      private var m_txtPrice:TextField;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_index:int;
      
      private var m_itemId:int;
      
      private var m_maxValue:int = 100000;
      
      private var m_nowValue:int;
      
      private var m_mallData:MallData;
      
      private var m_gridHammer:F_absGrid;
      
      private var m_mcHuobi:MovieClip;
      
      public function ChuiziUI(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_txtCount = m_content["fla_txtCount"];
         m_txtPrice = m_content["fla_txtPrice"];
         m_btnBuy = m_content["fla_btnBuy"];
         m_gridHammer = new F_absGrid(param2,m_content["fla_gridHammer"]);
         m_mcHuobi = m_content["fla_mcHuobi"];
         m_btnBuy.addEventListener("click",onMouseClick);
         switch(param2 - 1)
         {
            case 0:
               m_itemId = 360;
               break;
            case 1:
               m_itemId = 361;
         }
         m_nowValue = DragonVallyModule.getInstance().getHammerCount(param2);
         m_mallData = MallDataControl.getInstance().getMallDataByIndex(m_itemId);
         m_txtPrice.text = m_mallData.price.toString();
         var _loc3_:PropBaseData = GameData.g_propList.getProp(30056 + param2);
         m_gridHammer.addOrUpdateIcon(_loc3_);
         m_gridHammer.getGridIcon().showQualityEff = false;
         m_mcHuobi.gotoAndStop(param2);
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:PropBaseData = m_mallData.prop;
         if(m_maxValue <= m_nowValue)
         {
            HintTextControl.getInstance().showMsgById(1613);
            PromptControl.getInstance().debugText("满了");
            return;
         }
         _loc2_.maxHeapNum = m_maxValue - m_nowValue;
         ShopControl.getInstance().openBuyWindow(_loc2_,2,0,m_mallData,true);
      }
      
      public function update() : void
      {
         m_txtCount.text = DragonVallyModule.getInstance().getHammerCount(m_index - 1).toString();
      }
   }
}

