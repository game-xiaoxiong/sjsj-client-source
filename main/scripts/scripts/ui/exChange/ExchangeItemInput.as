package ui.exChange
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.data.KingdomDataControl;
   import net.protocol.kingdom.KingdomSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.exChange.base.ExchangeNumberInput;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.CommonUtils;
   
   public class ExchangeItemInput extends F_window
   {
      
      private var m_data:Object;
      
      private var m_txtTitle:F_label;
      
      private var m_txtRatio:F_label;
      
      private var m_btnConfirm:F_button;
      
      private var m_srcItem:F_absGrid;
      
      private var m_dstItem:F_absGrid;
      
      private var m_srcInput:ExchangeNumberInput;
      
      private var m_dstInput:ExchangeNumberInput;
      
      public function ExchangeItemInput()
      {
         super();
         hasMask = true;
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_NJK_ExChange_Item") as MovieClip;
         m_txtTitle = new F_label(m_mainView["fla_textTitle"] as TextField);
         m_txtRatio = new F_label(m_mainView["fla_textItemRatio"] as TextField);
         m_txtRatio.bold = true;
         m_btnConfirm = new F_button(m_mainView["fla_btnConfirm"] as SimpleButton);
         m_srcItem = new F_absGrid(0,m_mainView["fla_mcIcon1"] as MovieClip);
         m_dstItem = new F_absGrid(1,m_mainView["fla_mcIcon2"] as MovieClip);
         m_srcInput = new ExchangeNumberInput(m_mainView["fla_mcChangeNumber1"] as MovieClip);
         m_dstInput = new ExchangeNumberInput(m_mainView["fla_mcChangeNumber2"] as MovieClip);
         m_btnConfirm.addEventListener("click",onConfirm);
         m_srcInput.addEventListener("change",onsrcNumberChange);
         m_dstInput.addEventListener("change",onDstNumberChange);
         super.createChildren();
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:int = int(m_data["ItemDst"]);
         if(_loc2_ == 34 || _loc2_ == 33)
         {
            if(KingdomDataControl.getInstance().checkWareWillFull(m_dstInput.curValue))
            {
               _loc4_ = "兑换后，资源总数将超过仓库上限";
               _loc3_ = new PromptMsgCanCallBack(_loc4_,"系统提示",1,adjustExchangeNum);
               _loc3_.yesLabel = "调整数量";
               PromptWindowControl.getInstance().prompt(_loc3_);
               return;
            }
         }
         confirmToExchange();
      }
      
      private function confirmToExchange() : void
      {
         KingdomSend.sendExchangeItem(int(m_data["ExchangeID"]),m_dstInput.curValue);
      }
      
      private function adjustExchangeNum() : void
      {
         var _loc1_:int = KingdomDataControl.getInstance().getWareEmptyCount();
         m_dstInput.setValueWithoutEvent(_loc1_);
         m_srcInput.setValueWithoutEvent(getSrcByDst(_loc1_));
      }
      
      private function onsrcNumberChange(param1:Event) : void
      {
         m_dstInput.setValueWithoutEvent(getDstBySrc(m_srcInput.curValue));
      }
      
      private function onDstNumberChange(param1:Event) : void
      {
         m_srcInput.setValueWithoutEvent(getSrcByDst(m_dstInput.curValue));
      }
      
      private function getSrcByDst(param1:int) : int
      {
         return Math.ceil(param1 / int(m_data["RatioDst"]) * int(m_data["RatioSrc"]));
      }
      
      private function getDstBySrc(param1:int) : int
      {
         return Math.floor(param1 / int(m_data["RatioSrc"]) * int(m_data["RatioDst"]));
      }
      
      public function set typeList(param1:Array) : void
      {
         m_data = ExChangeControl.getInstance().getItemExchangeDataById(param1[0]);
         m_txtTitle.text = m_data["name"];
         m_txtRatio.text = m_data["RatioSrc"] + " : " + m_data["RatioDst"];
         m_srcItem.addOrUpdateIcon(GameData.g_propList.getProp(m_data["ItemSrc"]));
         m_dstItem.addOrUpdateIcon(GameData.g_propList.getProp(m_data["ItemDst"]));
         var _loc2_:int = CommonUtils.getCountByResId(m_data["ItemSrc"]);
         m_srcInput.maxValue = _loc2_;
         m_dstInput.maxValue = getDstBySrc(_loc2_);
      }
   }
}

