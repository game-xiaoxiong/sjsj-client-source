package func.nation.invest
{
   import cfg.Global;
   import control.MoneyControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.nation.Send;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import uiComponent.window.F_window;
   import utils.FormatUtils;
   
   public class NationInvestPanel extends F_window
   {
      
      private var m_type:int = 1;
      
      private var m_curPage:int;
      
      private var m_tipLiuBei:F_itemTip;
      
      private var m_tipCaoCao:F_itemTip;
      
      private var m_tipSunQuan:F_itemTip;
      
      private var m_tipZhangJiao:F_itemTip;
      
      private var m_txtGoldOwn:F_label;
      
      private var m_mcInvestOnce:NationInvestOnce;
      
      private var m_mcInvestMonthly:NationInvestMonthly;
      
      private var m_mcTitles:MovieClip;
      
      private var m_mcPain:MovieClip;
      
      private var m_btnGetBG:F_button;
      
      private var m_mcHasGet:MovieClip;
      
      private var m_backGround:MovieClip;
      
      public function NationInvestPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         moveable = false;
         m_resourceList = ["NationFoundedInvest"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.refreshPanel();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_NationFound_Invest") as MovieClip;
         m_backGround = m_mainView["fla_mcBackGround"];
         (m_backGround["fla_btnClose"] as SimpleButton).addEventListener("click",onCloseClick);
         m_mcInvestOnce = new NationInvestOnce(m_mainView["fla_mcInvestOnce"] as MovieClip);
         m_mcInvestMonthly = new NationInvestMonthly(m_mainView["fla_mcInvestMonthly"] as MovieClip);
         m_tipLiuBei = new F_itemTip(m_mainView["fla_mcLiuBei"] as MovieClip);
         m_tipLiuBei.tipContent = "";
         m_tipCaoCao = new F_itemTip(m_mainView["fla_mcCaoCao"] as MovieClip);
         m_tipCaoCao.tipContent = "";
         m_tipSunQuan = new F_itemTip(m_mainView["fla_mcSunQuan"] as MovieClip);
         m_tipSunQuan.tipContent = "";
         m_tipZhangJiao = new F_itemTip(m_mainView["fla_mcZhangJiao"] as MovieClip);
         m_tipZhangJiao.tipContent = "";
         m_txtGoldOwn = new F_label(m_mainView["fla_txtGoldOwn"] as TextField);
         m_mcPain = m_mainView["fla_mcPay"];
         m_mcPain.visible = false;
         initOld();
         super.createChildren();
         this.refreshPanel();
      }
      
      private function onCloseClick(param1:MouseEvent) : void
      {
         this.windowClose();
      }
      
      public function refresh() : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         refreshPanel();
      }
      
      private function refreshPanel() : void
      {
         switch(m_type)
         {
            case 0:
               refreshData();
               updatePain();
               break;
            case 1:
            case 2:
               switchTab(m_type);
               updatePain();
         }
      }
      
      private function switchTab(param1:int) : void
      {
         m_curPage = param1;
         switch(param1 - 1)
         {
            case 0:
               m_tipLiuBei.tipContent = "战鬼来袭，我们要万众齐心，提升实力！";
               m_tipCaoCao.tipContent = "我大魏国将士岂能有弱兵焉？！";
               m_tipSunQuan.tipContent = "每天努力10分钟，100级指日可待。";
               m_tipZhangJiao.tipContent = "升到100级，副本你无敌！";
               m_mcInvestOnce.visible = true;
               m_mcInvestMonthly.visible = false;
               Send.requestNationInvestInfo();
               break;
            case 1:
               m_tipLiuBei.tipContent = "充实国库，蜀国需要你的建设！";
               m_tipCaoCao.tipContent = "如为壮大我大魏出力，本王重重有赏！";
               m_tipSunQuan.tipContent = "到哪都找不到比投资国家建设回报更丰厚的了。";
               m_tipZhangJiao.tipContent = "要养活群雄那么多人可不是件简单事！";
               m_mcInvestOnce.visible = false;
               m_mcInvestMonthly.visible = true;
               Send.requestChargeInvestInfo();
         }
      }
      
      private function refreshData() : void
      {
         m_txtGoldOwn.text = MoneyControl.getInstance().getFormatGold();
         switch(m_curPage - 1)
         {
            case 0:
               m_mcInvestOnce.refresh();
               break;
            case 1:
               m_mcInvestMonthly.refresh();
         }
      }
      
      public function set type(param1:int) : void
      {
         m_type = param1;
      }
      
      private function updatePain() : void
      {
         if(NationInvestDataControl.getInstance().iIs_Old_new == 0)
         {
            m_mcPain.visible = true;
            if(m_btnGetBG != null)
            {
               if(NationInvestDataControl.getInstance().iBagStage == 0)
               {
                  m_mcHasGet.visible = false;
                  m_btnGetBG.visible = true;
               }
               else
               {
                  m_mcHasGet.visible = true;
                  m_btnGetBG.visible = false;
               }
            }
         }
         else
         {
            m_mcPain.visible = false;
         }
      }
      
      private function initOld() : void
      {
         if(m_mcPain == null)
         {
            return;
         }
         var _loc2_:F_absGrid = new F_absGrid(0,m_mcPain["fla_mcGrid"]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(18069);
         _loc1_.curHeapNum = 1;
         _loc2_.addOrUpdateIcon(_loc1_);
         m_btnGetBG = new F_button(m_mcPain["fla_btnGet"] as SimpleButton);
         m_btnGetBG.addEventListener("click",onGetBG);
         m_mcHasGet = m_mcPain["fla_mcHasGot"];
      }
      
      private function onGetBG(param1:MouseEvent) : void
      {
         PromptControl.getInstance().debugText("get bg");
         Send.requestOldBag();
      }
      
      public function refreshAfter() : void
      {
         m_txtGoldOwn.text = FormatUtils.formatCountToMoney(MoneyControl.getInstance().gold - 100);
      }
   }
}

