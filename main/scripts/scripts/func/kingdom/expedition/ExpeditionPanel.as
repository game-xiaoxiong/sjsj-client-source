package func.kingdom.expedition
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.StorageBuildingData;
   import net.protocol.kingdom.KingdomSend;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import uiComponent.window.F_window;
   
   public class ExpeditionPanel extends F_window
   {
      
      private const REWARD_LIST:Array = [33];
      
      private var m_mcElite:MovieClip;
      
      private var m_mcGeneral:MovieClip;
      
      private var m_tipElite:F_itemTip;
      
      private var m_tipGeneral:F_itemTip;
      
      private var m_btnElite:F_button;
      
      private var m_btnGeneral:F_button;
      
      private var m_mcEffectElite:MovieClip;
      
      private var m_mcEffectGeneral:MovieClip;
      
      private var m_txtOwnFood:F_label;
      
      private var m_txtOwnStone:F_label;
      
      private var m_txtCostElite:F_label;
      
      private var m_txtCostGeneral:F_label;
      
      private var m_txtStorageInfo:F_label;
      
      private var m_progressBar:F_progressBar;
      
      public function ExpeditionPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_barType = 1;
         isExclusive = true;
         exclusiveType = 1;
         m_resourceList = ["KingdomExpedition"];
         closeByEsc = false;
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_Kingdom_Expedition_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.addInit();
         this.refresh();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.addInit();
         this.refresh();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         this.removeInit();
      }
      
      private function addInit() : void
      {
         m_btnElite.addEventListener("click",onElite);
         m_btnGeneral.addEventListener("click",onGeneral);
      }
      
      private function removeInit() : void
      {
         m_btnElite.removeEventListener("click",onElite);
         m_btnGeneral.removeEventListener("click",onGeneral);
      }
      
      private function onElite(param1:MouseEvent) : void
      {
         KingdomSend.requestExpeditionId(2);
      }
      
      private function onGeneral(param1:MouseEvent) : void
      {
         KingdomSend.requestExpeditionId(1);
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         var _loc4_:F_absGrid = null;
         var _loc3_:PropBaseData = null;
         m_mcElite = m_mainView["fla_mcEliteMode"] as MovieClip;
         m_mcGeneral = m_mainView["fla_mcGeneralMode"] as MovieClip;
         m_btnElite = new F_button(m_mcElite["fla_btnElite"] as SimpleButton);
         m_btnGeneral = new F_button(m_mcGeneral["fla_btnGeneral"] as SimpleButton);
         m_tipElite = new F_itemTip(m_mcElite);
         m_tipElite.tipContent = "";
         m_tipGeneral = new F_itemTip(m_mcGeneral);
         m_tipGeneral.tipContent = "";
         m_mcEffectElite = m_mainView["fla_mcEffectElite"] as MovieClip;
         m_mcEffectGeneral = m_mainView["fla_mcEffectGeneral"] as MovieClip;
         m_mcEffectElite.mouseChildren = false;
         m_mcEffectElite.mouseEnabled = false;
         m_mcEffectGeneral.mouseChildren = false;
         m_mcEffectGeneral.mouseEnabled = false;
         this.pushMovingObject(m_btnElite.button);
         this.pushMovingObject(m_btnGeneral.button);
         this.pushMovingObject(m_mcEffectElite);
         this.pushMovingObject(m_mcEffectGeneral);
         this.pushMovingObject(m_mainView["fla_mcEffect"]);
         _loc1_ = 0;
         while(_loc1_ < REWARD_LIST.length)
         {
            _loc4_ = new F_absGrid(_loc1_,m_mainView["fla_mcReward" + _loc1_] as MovieClip);
            _loc3_ = GameData.g_propList.getProp(REWARD_LIST[_loc1_]);
            _loc4_.addOrUpdateIcon(_loc3_);
            _loc1_++;
         }
         m_txtOwnFood = new F_label(m_mainView["fla_txtOwnFood"] as TextField);
         var _loc2_:TextFormat = m_txtOwnFood.textField.defaultTextFormat;
         _loc2_.bold = true;
         m_txtOwnFood.textField.defaultTextFormat = _loc2_;
         m_txtOwnStone = new F_label(m_mainView["fla_txtOwnStone"] as TextField);
         _loc2_ = m_txtOwnStone.textField.defaultTextFormat;
         _loc2_.bold = true;
         m_txtOwnStone.textField.defaultTextFormat = _loc2_;
         m_txtCostElite = new F_label(m_mainView["fla_txtCostElite"] as TextField);
         _loc2_ = m_txtCostElite.textField.defaultTextFormat;
         _loc2_.bold = true;
         m_txtCostElite.textField.defaultTextFormat = _loc2_;
         m_txtCostGeneral = new F_label(m_mainView["fla_txtCostGeneral"] as TextField);
         _loc2_ = m_txtCostGeneral.textField.defaultTextFormat;
         _loc2_.bold = true;
         m_txtCostGeneral.textField.defaultTextFormat = _loc2_;
         m_txtStorageInfo = new F_label(m_mainView["fla_mcStorage"]["fla_txtCount"] as TextField);
         m_progressBar = new F_progressBar(m_mainView["fla_mcStorage"]);
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         KingdomModule.getInstance().openPanel();
      }
      
      public function refresh() : void
      {
         var _loc2_:int = KingdomDataControl.getInstance().getResNumByType(34);
         var _loc1_:int = KingdomDataControl.getInstance().getResNumByType(33);
         m_txtOwnFood.text = _loc2_.toString();
         m_txtOwnStone.text = _loc1_.toString();
         m_txtCostElite.text = KingdomExpeditionControl.elite_mode_cost.toString();
         m_txtCostGeneral.text = KingdomExpeditionControl.general_mode_cost.toString();
         var _loc3_:StorageBuildingData = KingdomDataControl.getInstance().getBuildingData(4) as StorageBuildingData;
         m_progressBar.maxValue = _loc3_.currentStorage;
         m_progressBar.nowValue = _loc2_ + _loc1_;
         m_txtStorageInfo.text = m_progressBar.nowValue + "/" + m_progressBar.maxValue;
         if(_loc2_ < KingdomExpeditionControl.elite_mode_cost)
         {
            m_btnElite.enabled = false;
            m_mcEffectElite.visible = false;
            m_tipElite.tipContent = "资源不足";
         }
         else
         {
            m_btnElite.enabled = true;
            m_mcEffectElite.visible = true;
            m_tipElite.tipContent = "";
         }
         if(_loc2_ < KingdomExpeditionControl.general_mode_cost)
         {
            m_btnGeneral.enabled = false;
            m_mcEffectGeneral.visible = false;
            m_tipGeneral.tipContent = "资源不足";
         }
         else
         {
            m_btnGeneral.enabled = true;
            m_mcEffectGeneral.visible = true;
            m_tipGeneral.tipContent = "";
         }
      }
   }
}

