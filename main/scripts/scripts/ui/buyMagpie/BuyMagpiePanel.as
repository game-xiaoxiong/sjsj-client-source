package ui.buyMagpie
{
   import cfg.Global;
   import common.php_interface.PayJs;
   import control.HintTextControl;
   import control.MoneyControl;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.buyMagpie.Send;
   import ui.activity.ActivityButtonContorl;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_button;
   import wx.core.UIComponent;
   
   public class BuyMagpiePanel extends UIComponent
   {
      
      private var m_closeBtn:F_button;
      
      private var m_openSev:F_button;
      
      private var m_buyArr:Array;
      
      private var m_view:MovieClip;
      
      private var m_goldNumTxt:TextField;
      
      private var prompt:PromptMsgCanCallBack;
      
      private var bird_id:int;
      
      private var bird_num:int;
      
      public function BuyMagpiePanel()
      {
         super();
         hasMask = true;
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         super.createChildren();
         m_view = Global.g_ResourcesManager.getResForDisObj("SJ_BuyMagpie_Main") as MovieClip;
         addElement(m_view);
         m_closeBtn = new F_button(m_view["fla_btnClose"]);
         m_openSev = new F_button(m_view["fla_btnQiXiHuoDongMianBan"]);
         m_buyArr = [];
         _loc1_ = 0;
         while(_loc1_ < 12)
         {
            m_buyArr.push(m_view["fla_mcLing" + _loc1_.toString()]);
            m_buyArr[_loc1_]["fla_txtMoney"].mouseEnabled = false;
            if(_loc1_ < 6)
            {
               m_buyArr[_loc1_]["fla_txtMoney"].text = "1";
            }
            else
            {
               m_buyArr[_loc1_]["fla_txtMoney"].text = "10";
            }
            _loc1_++;
         }
         m_goldNumTxt = m_view["fla_txtYuanBaoShu"];
         m_goldNumTxt.text = MoneyControl.getInstance().gold.toString();
         m_goldNumTxt.selectable = false;
         m_goldNumTxt.mouseEnabled = false;
         initListener();
      }
      
      private function initListener() : void
      {
         var _loc1_:F_button = null;
         var _loc2_:int = 0;
         m_closeBtn.addEventListener("click",onClosePanel);
         m_openSev.addEventListener("click",onOpenSevPanel);
         _loc2_ = 0;
         while(_loc2_ < 12)
         {
            _loc1_ = new F_button(m_buyArr[_loc2_]["fla_btnAnNiu0"]);
            _loc1_.name = "fla_btnAnNiu" + _loc2_.toString();
            _loc1_.addEventListener("click",onBuyClick);
            _loc2_++;
         }
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "fla_btnAnNiu0":
               sendData(30005,5);
               break;
            case "fla_btnAnNiu1":
               sendData(30003,5);
               break;
            case "fla_btnAnNiu2":
               sendData(30006,5);
               break;
            case "fla_btnAnNiu3":
               sendData(30002,5);
               break;
            case "fla_btnAnNiu4":
               sendData(30004,5);
               break;
            case "fla_btnAnNiu5":
               sendData(30001,5);
               break;
            case "fla_btnAnNiu6":
               sendData(30005,50);
               break;
            case "fla_btnAnNiu7":
               sendData(30003,50);
               break;
            case "fla_btnAnNiu8":
               sendData(30006,50);
               break;
            case "fla_btnAnNiu9":
               sendData(30002,50);
               break;
            case "fla_btnAnNiu10":
               sendData(30004,50);
               break;
            case "fla_btnAnNiu11":
               sendData(30001,50);
         }
      }
      
      private function sendData(param1:int, param2:int) : void
      {
         var _loc4_:String = null;
         bird_id = param1;
         bird_num = param2;
         if(MoneyControl.getInstance().gold < int(param2 * 0.2))
         {
            HintTextControl.getInstance().showMsgById(903,PayJs.ShowPayView);
            return;
         }
         var _loc3_:String = "提示";
         switch(param1 - 30001)
         {
            case 0:
               _loc4_ = "你确定要花费" + int(param2 * 0.2) + "元宝购买蓝色喜鹊" + param2 + "只吗？";
               break;
            case 1:
               _loc4_ = "你确定要花费" + int(param2 * 0.2) + "元宝购买黑色喜鹊" + param2 + "只吗？";
               break;
            case 2:
               _loc4_ = "你确定要花费" + int(param2 * 0.2) + "元宝购买红色喜鹊" + param2 + "只吗？";
               break;
            case 3:
               _loc4_ = "你确定要花费" + int(param2 * 0.2) + "元宝购买绿色喜鹊" + param2 + "只吗？";
               break;
            case 4:
               _loc4_ = "你确定要花费" + int(param2 * 0.2) + "元宝购买白色喜鹊" + param2 + "只吗？";
               break;
            case 5:
               _loc4_ = "你确定要花费" + int(param2 * 0.2) + "元宝购买黄色喜鹊" + param2 + "只吗？";
         }
         prompt = new PromptMsgCanCallBack(_loc4_,_loc3_,2,sendDataOK);
         PromptWindowControl.getInstance().prompt(prompt);
      }
      
      private function sendDataOK() : void
      {
         Send.sendData(bird_id,bird_num);
      }
      
      private function onOpenSevPanel(param1:MouseEvent) : void
      {
         ActivityButtonContorl.getInstance().openEXchangePanel();
      }
      
      private function onClosePanel(param1:MouseEvent) : void
      {
         BuyMagpieControl.getInstance().closePanel();
      }
      
      public function updateGold() : void
      {
         m_goldNumTxt.text = MoneyControl.getInstance().gold.toString();
      }
   }
}

