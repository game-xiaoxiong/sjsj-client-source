package func.unifyWorld
{
   import cfg.Global;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class DistributeArmyPanel extends F_window
   {
      
      private var m_soulListItemVec:Vector.<SoulListItems>;
      
      private var m_armyListItemVec:Vector.<ArmyListItems>;
      
      private var m_soulSumPowerLabel:F_label;
      
      private var m_armySumPowerLabel:F_label;
      
      private var m_allArmyAttackBtn:F_button;
      
      public function DistributeArmyPanel(param1:MovieClip = null)
      {
         super(param1);
         this.m_soulListItemVec = new Vector.<SoulListItems>();
         this.m_armyListItemVec = new Vector.<ArmyListItems>();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["DistributeArmy"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.update();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_DistributeArmy_Panel") as MovieClip;
         this.initName();
         super.createChildren();
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         DistributeArmyModule.getInstance().distributeArmyData.currentSoulSlotId = 0;
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            this.m_soulListItemVec.push(new SoulListItems(m_mainView["fla_soulListItem" + (_loc1_ + 1)] as MovieClip,_loc1_));
            _loc1_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            this.m_armyListItemVec.push(new ArmyListItems(m_mainView["fla_mcArmyList" + (_loc2_ + 1)] as MovieClip,_loc2_));
            _loc2_++;
         }
         this.m_soulSumPowerLabel = new F_label(m_mainView["fla_textSoulSumPower"] as TextField);
         this.m_armySumPowerLabel = new F_label(m_mainView["fla_textArmySumPower"] as TextField);
         this.m_allArmyAttackBtn = new F_button(m_mainView["fla_btnAllArmyAttack"]);
         this.m_allArmyAttackBtn.addEventListener("click",onAllArmyAttack);
         this.addShadowEvents();
         this.update();
      }
      
      private function addShadowEvents() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            this.m_soulListItemVec[_loc1_].selectSoulBtn.addEventListener("click",onSelectShadow);
            this.m_soulListItemVec[_loc1_].exchangeSoulBtn.addEventListener("click",onExchangeShadow);
            _loc1_++;
         }
      }
      
      private function onSelectShadow(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            this.m_soulListItemVec[_loc2_].shadowTipMove();
            _loc2_++;
         }
      }
      
      private function onExchangeShadow(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            this.m_soulListItemVec[_loc2_].shadowTipMove();
            _loc2_++;
         }
      }
      
      private function onAllArmyAttack(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      public function update() : void
      {
         this.updateVectors();
         this.updateLabels();
      }
      
      public function updateVectors() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            this.m_soulListItemVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      private function caculateSoulsPower() : void
      {
         var _loc1_:int = 0;
         var _loc4_:SoulSlotData = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            _loc4_ = SoulModel.getInstance().getSoul(_loc1_ + 1);
            if(_loc4_ && _loc4_.ball)
            {
               SoulAttrCalculater.getInstance().calcAttr(_loc4_.ball);
               _loc2_ = int(SoulAttrCalculater.getInstance().combat);
               _loc3_ += _loc2_;
            }
            _loc1_++;
         }
         DistributeArmyModule.getInstance().distributeArmyData.allSoulsPower = _loc3_;
      }
      
      public function updateLabels() : void
      {
         this.caculateSoulsPower();
         var _loc1_:int = DistributeArmyModule.getInstance().distributeArmyData.allSoulsPower;
         this.m_soulSumPowerLabel.text = "" + _loc1_;
         this.m_armySumPowerLabel.text = "";
      }
   }
}

