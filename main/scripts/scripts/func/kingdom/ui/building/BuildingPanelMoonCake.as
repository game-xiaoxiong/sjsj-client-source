package func.kingdom.ui.building
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.donateRank.KingdomDonateControl;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_itemType;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class BuildingPanelMoonCake extends BuildingPanelFoodOrStone
   {
      
      private var m_mcExpBar:F_progressBar;
      
      private var m_txtExpCount:F_label;
      
      private var m_txtUncookedNum:F_label;
      
      private var m_txtCookedNum:F_label;
      
      private var m_tipUncooked:F_itemTip;
      
      private var m_tipCooked:F_itemTip;
      
      private var m_btnRank:F_button;
      
      private var m_curExp:int = -1;
      
      private var m_maxExp:int = -1;
      
      private var m_txtNeedMore:TextField;
      
      private var m_typeUncooked:F_itemType;
      
      private var m_typeCooked:F_itemType;
      
      public function BuildingPanelMoonCake(param1:int, param2:MovieClip = null)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         super.initName();
         m_mcExpBar = new F_progressBar(m_mainView["fla_mcExpBar"] as MovieClip);
         m_txtExpCount = new F_label(m_mainView["fla_mcExpBar"]["fla_txtCount"] as TextField);
         m_txtUncookedNum = new F_label(m_mainView["fla_txtUncookedNum"] as TextField);
         m_txtCookedNum = new F_label(m_mainView["fla_txtCookedNum"] as TextField);
         var _loc1_:TextFormat = m_txtUncookedNum.textField.defaultTextFormat;
         _loc1_.bold = true;
         m_txtUncookedNum.textField.defaultTextFormat = _loc1_;
         _loc1_ = m_txtCookedNum.textField.defaultTextFormat;
         _loc1_.bold = true;
         m_txtCookedNum.textField.defaultTextFormat = _loc1_;
         m_tipUncooked = new F_itemTip(m_mainView["fla_mcUncooked"] as MovieClip);
         m_tipCooked = new F_itemTip(m_mainView["fla_mcCooked"] as MovieClip);
         m_typeUncooked = new F_itemType(m_mainView["fla_mcUncooked"],false);
         m_typeUncooked.setType(18115);
         m_typeCooked = new F_itemType(m_mainView["fla_mcCooked"],false);
         m_typeCooked.setType(18116);
         m_txtNeedMore = m_mainView["fla_txtMore"];
         m_tipUncooked.tipContent = "黑喜糖";
         m_tipCooked.tipContent = "红喜糖";
         m_btnRank = new F_button(m_mainView["fla_btnRank"] as SimpleButton);
         m_btnRank.addEventListener("click",onShowRank);
      }
      
      override public function update(param1:int = 0) : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         if(!this.m_loadCompleted || !this.isPopUp)
         {
            return;
         }
         super.update(param1);
         var _loc6_:int = KingdomDataControl.getInstance().getResNumByType(30049);
         var _loc3_:int = KingdomDataControl.getInstance().getResNumByType(30047);
         var _loc4_:int = KingdomDataControl.getInstance().getResNumByType(30048);
         var _loc2_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(m_buildingId);
         var _loc5_:Array = KingdomDataControl.getInstance().getLevelUpCostByBuildingAndLevel(m_buildingId,_loc2_.level);
         if(_loc5_ && _loc5_.length > 0)
         {
            _loc8_ = int(_loc5_[30049]);
            if(m_curExp != _loc6_ || m_maxExp != _loc8_)
            {
               m_maxExp = _loc8_;
               m_curExp = _loc6_;
               m_mcExpBar.maxValue = _loc8_;
               m_mcExpBar.nowValue = m_curExp;
               m_txtExpCount.text = m_curExp + "/" + _loc8_;
            }
            _loc7_ = _loc8_ - _loc6_;
            if(_loc7_ > 0)
            {
               m_txtNeedMore.text = (Math.floor(_loc7_ / 50) + 1).toString();
            }
            else
            {
               m_txtNeedMore.text = "0";
            }
         }
         else if(m_curExp != 0)
         {
            m_curExp = 0;
            m_mcExpBar.nowValue = m_mcExpBar.maxValue;
            m_txtExpCount.text = "满级";
         }
         m_txtUncookedNum.text = "x" + _loc3_.toString();
         m_txtCookedNum.text = "x" + _loc4_.toString();
      }
      
      private function onShowRank(param1:MouseEvent) : void
      {
         KingdomDonateControl.getInstance().openPanel();
      }
   }
}

