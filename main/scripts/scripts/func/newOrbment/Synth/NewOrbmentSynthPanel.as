package func.newOrbment.Synth
{
   import cfg.Global;
   import control.MoneyControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.orbmentQuickBuy.MallOrbmentControl;
   import func.newOrbment.NewOrbmentControl;
   import func.newOrbment.levelUp.NewOrbmentLevelUpCost;
   import func.orbment.OneOrbmentStone;
   import func.orbment.OneOrbmentSynth;
   import func.orbment.OrbmentConfig;
   import func.orbment.OrbmentModule;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class NewOrbmentSynthPanel extends F_window
   {
      
      private static const ITEM_COUNT:int = 2;
      
      private var m_mcMakeStone:MovieClip;
      
      private var m_mcUpgradeStone:MovieClip;
      
      private var m_makeStone:NewOrbmentStoneInfo;
      
      private var m_originalStone:NewOrbmentStoneInfo;
      
      private var m_upgradeStone:NewOrbmentStoneInfo;
      
      private var m_silverCost:F_label;
      
      private var m_costType:F_label;
      
      private var m_mcVec:Vector.<NewOrbmentLevelUpCost>;
      
      private var m_mcNotEnoughHint:MovieClip;
      
      private var m_mcEnoughHint:MovieClip;
      
      private var m_buyAll:SimpleButton;
      
      private var m_buyMore:SimpleButton;
      
      private var m_btnSynth:F_button;
      
      private var m_btnUpgrade:F_button;
      
      private var m_currentTargetId:int;
      
      private var m_currentSynth:OneOrbmentSynth;
      
      public function NewOrbmentSynthPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = false;
         m_barType = 2;
         moveable = true;
         this.layer = 9;
         m_resourceList = ["OrbmentPanel"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.refresh();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_Synth_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mcMakeStone = m_mainView["fla_mcMakeStone"] as MovieClip;
         m_mcUpgradeStone = m_mainView["fla_mcUpgradeStone"] as MovieClip;
         m_makeStone = new NewOrbmentStoneInfo(m_mcMakeStone,2);
         m_originalStone = new NewOrbmentStoneInfo(m_mcUpgradeStone["fla_mcOriginalStone"] as MovieClip,0);
         m_upgradeStone = new NewOrbmentStoneInfo(m_mcUpgradeStone["fla_mcUpgradeStone"] as MovieClip,2);
         m_mcNotEnoughHint = m_mainView["fla_mcNotEnoughHint"] as MovieClip;
         m_mcEnoughHint = m_mainView["fla_mcEnoughHint"] as MovieClip;
         m_mcVec = new Vector.<NewOrbmentLevelUpCost>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_mcVec.push(new NewOrbmentLevelUpCost(m_mainView["fla_mcCost" + _loc1_]));
            _loc1_++;
         }
         m_costType = new F_label(m_mainView["fla_txtType"] as TextField);
         m_silverCost = new F_label(m_mainView["fla_mcMoneyCost"]["fla_textSilver"]);
         m_btnSynth = new F_button(m_mainView["fla_btnSynth"] as SimpleButton);
         m_btnUpgrade = new F_button(m_mainView["fla_btnUpgrade"] as SimpleButton);
         m_buyAll = m_mcNotEnoughHint["fla_btnBuyAll"] as SimpleButton;
         m_buyAll.addEventListener("click",onBuyMore);
         m_buyMore = m_mcEnoughHint["fla_btnBuyMore"] as SimpleButton;
         m_buyMore.addEventListener("click",onBuyMore);
         m_btnSynth.addEventListener("click",onSynth);
         m_btnUpgrade.addEventListener("click",onSynth);
      }
      
      private function onBuyMore(param1:MouseEvent) : void
      {
         MallOrbmentControl.getInstance().openPanel();
      }
      
      private function onSynth(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().requestSynthById(this.m_currentSynth.id);
         OrbmentModule.getInstance().cacheorbmentUseGet = GameData.g_propList.getProp(m_currentTargetId).name;
      }
      
      public function setTargetId(param1:int) : void
      {
         this.m_currentTargetId = param1;
         m_currentSynth = OrbmentConfig.getInstance().getSynthDataByTargetId(this.m_currentTargetId);
         this.refresh();
      }
      
      public function refresh() : void
      {
         var _loc4_:Object = null;
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         if(!this.isPopUp)
         {
            return;
         }
         if(!this.m_loadCompleted)
         {
            return;
         }
         var _loc3_:OneOrbmentStone = OrbmentConfig.getInstance().getStoneById(this.m_currentTargetId);
         if(m_currentSynth && _loc3_)
         {
            _loc1_ = 0;
            for each(_loc4_ in m_currentSynth.sepithCost)
            {
               if(_loc4_.id % 10 == 0)
               {
                  this.m_mcVec[_loc1_].visible = true;
                  this.m_mcVec[_loc1_].resetData(_loc4_.id,_loc4_.count);
                  _loc1_++;
               }
            }
            _loc5_ = 0;
            while(_loc5_ < _loc1_)
            {
               this.m_mcVec[_loc5_].x = (2 - _loc1_ + (_loc5_ << 1)) * 75 + 70;
               _loc5_++;
            }
            _loc1_;
            while(_loc1_ < 2)
            {
               this.m_mcVec[_loc1_].visible = false;
               _loc1_++;
            }
            for each(_loc4_ in m_currentSynth.moneyCost)
            {
               if(_loc4_)
               {
                  _loc2_ = int(_loc4_.count);
                  _loc6_ = int(MoneyControl.getInstance().copper);
                  if(_loc6_ < _loc2_)
                  {
                     this.m_silverCost.htmlText = "<font color=\'#ff0000\'>" + _loc2_ + "</font>/" + _loc6_;
                  }
                  else
                  {
                     this.m_silverCost.htmlText = _loc2_ + "/" + _loc6_;
                  }
                  break;
               }
            }
            switch(OrbmentModule.getInstance().checkCanSynth(m_currentSynth.id))
            {
               case 0:
                  this.m_btnSynth.enabled = true;
                  this.m_btnUpgrade.enabled = true;
                  this.m_mcNotEnoughHint.visible = false;
                  this.m_mcEnoughHint.visible = true;
                  break;
               case 1:
                  this.m_btnSynth.enabled = false;
                  this.m_btnUpgrade.enabled = false;
                  this.m_mcNotEnoughHint.visible = true;
                  this.m_mcEnoughHint.visible = false;
                  break;
               case 2:
               case 3:
                  this.m_btnSynth.enabled = false;
                  this.m_btnUpgrade.enabled = false;
                  this.m_mcNotEnoughHint.visible = false;
                  this.m_mcEnoughHint.visible = true;
            }
            if(m_currentTargetId % 10 == 1)
            {
               m_mcMakeStone.visible = true;
               m_makeStone.resetData(m_currentTargetId);
               m_mcUpgradeStone.visible = false;
               m_btnSynth.visible = true;
               m_btnUpgrade.visible = false;
               m_costType.text = "合成消耗";
            }
            else
            {
               m_mcMakeStone.visible = false;
               m_mcUpgradeStone.visible = true;
               m_originalStone.resetData(m_currentTargetId - 1);
               m_upgradeStone.resetData(m_currentTargetId);
               m_btnSynth.visible = false;
               m_btnUpgrade.visible = true;
               m_costType.text = "升级消耗";
            }
         }
         else
         {
            this.hide();
            PromptControl.getInstance().autoDestroyText("石头或合成配方不存在");
         }
      }
   }
}

