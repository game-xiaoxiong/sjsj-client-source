package func.catchAGhost.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.catchAGhost.CatchAGhostControl;
   import func.catchAGhost.data.AreaConfigData;
   import func.catchAGhost.data.CatchAGhostData;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_itemType;
   import wx.core.UIComponent;
   
   public class CatchGhostExchangeView extends CommonSubUI
   {
      
      private var m_funcData:CatchAGhostData;
      
      private var m_areaItemVec:Vector.<AreaItem>;
      
      private var m_exchangeVec:Vector.<ExchangeItem>;
      
      private var m_txtSymbolNum:TextField;
      
      private var m_mcType:F_itemType;
      
      private var m_mcType2:F_itemType;
      
      private var m_btnGoAdventure:F_button;
      
      public function CatchGhostExchangeView(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         super(param1,param2,param3);
         m_funcData = CatchAGhostControl.getInstance().funcData;
         m_areaItemVec = new Vector.<AreaItem>();
         m_exchangeVec = new Vector.<ExchangeItem>();
         m_mcType = new F_itemType(m_content["fla_mcType"],false,true);
         m_mcType.setType(30208);
         _loc4_ = 1;
         while(_loc4_ <= 4)
         {
            m_areaItemVec.push(new AreaItem(m_content["fla_mcArea" + _loc4_],m_parentPanel,_loc4_));
            _loc4_++;
         }
         _loc5_ = 1;
         while(_loc5_ <= 5)
         {
            if(m_content["fla_mcExchangeItem" + _loc5_])
            {
               m_exchangeVec.push(new ExchangeItem(m_content["fla_mcExchangeItem" + _loc5_],m_parentPanel,_loc5_));
            }
            _loc5_++;
         }
         m_txtSymbolNum = m_content["fla_txtSymbolNum"];
         m_btnGoAdventure = new F_button(m_content["fla_btnGoAdventure"] as SimpleButton);
         m_btnGoAdventure.addEventListener("click",onGoAdventure);
      }
      
      private function onGoAdventure(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(180502);
         CatchAGhostControl.getInstance().closeBombPanel();
         CatchAGhostControl.getInstance().closePanel();
      }
      
      override public function abs_update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         super.abs_update();
         _loc3_ = 0;
         while(_loc3_ < m_areaItemVec.length)
         {
            m_areaItemVec[_loc3_].abs_update();
            _loc3_++;
         }
         _loc2_ = 0;
         while(_loc2_ < m_exchangeVec.length)
         {
            m_exchangeVec[_loc2_].abs_update();
            _loc2_++;
         }
         var _loc1_:int = AreaConfigData.getInstance().getItem(m_funcData.curArea).cost;
         if(m_funcData.numSymbol >= _loc1_)
         {
            m_txtSymbolNum.htmlText = m_funcData.numSymbol;
         }
         else
         {
            m_txtSymbolNum.htmlText = m_funcData.numSymbol;
         }
      }
      
      public function selectArea(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_areaItemVec.length)
         {
            m_areaItemVec[_loc2_].selected = false;
            _loc2_++;
         }
         m_areaItemVec[param1 - 1].selected = true;
      }
   }
}

