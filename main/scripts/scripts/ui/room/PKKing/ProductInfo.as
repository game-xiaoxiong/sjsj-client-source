package ui.room.PKKing
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.PKKing.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.properties.TypeSetting;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class ProductInfo extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_mcHoder:F_absGrid;
      
      private var m_txtName:TextField;
      
      private var m_txtValue:TextField;
      
      private var m_txtLimit:TextField;
      
      private var m_btnExchange:F_button;
      
      private var m_btnHasExchange:F_button;
      
      private var m_productNum:int;
      
      private var m_productId:int;
      
      private var m_needScore:int;
      
      public function ProductInfo(param1:MovieClip)
      {
         super();
         m_view = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_mcHoder = new F_absGrid(1,m_view["fla_mcIconHolder"]);
         m_txtName = m_view["fla_textItemName"];
         editorTxt(m_txtName,false);
         m_txtValue = m_view["fla_texNumber"];
         editorTxt(m_txtValue,false);
         m_txtLimit = m_view["fla_textItemLimit"];
         m_btnExchange = new F_button(m_view["fla_btnExchang"]);
         m_btnExchange.enabled = false;
         m_btnExchange.addEventListener("click",onExchangeProduct);
         m_btnHasExchange = new F_button(m_view["fla_btnHadExchang"]);
         m_btnHasExchange.enabled = false;
      }
      
      private function onExchangeProduct(param1:MouseEvent) : void
      {
         var _prop:PropBaseData;
         var _prompt:PromptMsgCanCallBack;
         var event:MouseEvent = param1;
         var onExchange:* = function():void
         {
            Send.exchangeProduct(m_productNum);
         };
         if(PKKingControl.getInstance().m_alert)
         {
            onExchange();
         }
         else
         {
            _prop = GameData.g_propList.getProp(m_productId);
            _prompt = new PromptMsgCanCallBack("是否花费" + m_needScore + "积分兑换" + TypeSetting.nameQuality1("[" + _prop.name + "]",_prop.quality),"系统提示",4,onExchange);
            _prompt.checkLabel = "本次登录不再提示";
            _prompt.checkBoxCallBack = onCheckBoxCallBack;
            _prompt.yesLabel = "确认";
            _prompt.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_prompt);
         }
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         PKKingControl.getInstance().m_alert = param1;
      }
      
      public function updateContent(param1:int, param2:int, param3:String, param4:int, param5:int, param6:int) : void
      {
         var _loc9_:int = 0;
         var _loc7_:Array = PKKingData.shopProudct;
         var _loc8_:int = 0;
         m_mcHoder.addOrUpdateIcon(GameData.g_propList.getProp(param2));
         m_txtName.text = param3;
         m_txtValue.text = param4.toString();
         m_needScore = param4;
         m_productNum = param1;
         m_productId = param2;
         _loc9_ = 0;
         while(_loc9_ < _loc7_.length)
         {
            if(param1 == _loc7_[_loc9_][0])
            {
               _loc8_ = int(_loc7_[_loc9_][1]);
               break;
            }
            _loc9_++;
         }
         m_txtLimit.text = "限兑:" + _loc8_ + "/" + param5;
         if(_loc8_ < param5)
         {
            m_btnExchange.visible = true;
            m_btnExchange.enabled = param4 <= PKKingData.integral;
            m_btnHasExchange.enabled = false;
         }
         else
         {
            m_btnExchange.visible = false;
            m_btnExchange.enabled = false;
            m_btnHasExchange.enabled = false;
         }
      }
      
      public function visibleOrNot(param1:Boolean) : void
      {
         m_view.visible = param1;
      }
      
      private function editorTxt(param1:TextField, param2:Boolean) : void
      {
         param1.mouseEnabled = param2;
         param1.selectable = param2;
         param1.text = "";
      }
   }
}

