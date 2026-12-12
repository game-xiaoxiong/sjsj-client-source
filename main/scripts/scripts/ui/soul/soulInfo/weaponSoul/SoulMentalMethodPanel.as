package ui.soul.soulInfo.weaponSoul
{
   import data.mentalMethod.MentalMethodAttrXmlData;
   import data.mentalMethod.MentalMethodData;
   import data.mentalMethod.MentalMethodStrenthenXmlData;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import newFunc.mentalMethod.MentalMethodControl;
   import uiComponent.text.F_label;
   
   public class SoulMentalMethodPanel
   {
      
      private var m_mainView:MovieClip;
      
      private var m_mcSuitTips:MovieClip;
      
      private var m_txtCurrLvl:F_label;
      
      private var m_txtNextLvl:F_label;
      
      private var m_mcAttr:MovieClip;
      
      private var m_txtAttr1:F_label;
      
      private var m_txtAttr2:F_label;
      
      private var m_mcSuit:MovieClip;
      
      private var m_txtSuitLv:F_label;
      
      private var m_suitLvl:int;
      
      private var m_gridVec:Vector.<SoulMentalMethodGrid>;
      
      public function SoulMentalMethodPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         abs_initChildrenName();
      }
      
      private function abs_initChildrenName() : void
      {
         var _loc2_:SoulMentalMethodGrid = null;
         var _loc1_:int = 0;
         m_mcSuitTips = m_mainView["fla_mcSuitTips"];
         m_mcSuitTips.visible = false;
         m_txtCurrLvl = new F_label(m_mcSuitTips["fla_txtCurrLvl"]);
         m_txtNextLvl = new F_label(m_mcSuitTips["fla_txtNextLvl"]);
         m_mcAttr = m_mcSuitTips["fla_mcAttr"];
         m_txtAttr1 = new F_label(m_mcAttr["fla_txtAttr1"]);
         m_txtAttr2 = new F_label(m_mcAttr["fla_txtAttr2"]);
         m_mcSuit = m_mainView["fla_mcSuit"];
         m_txtSuitLv = new F_label(m_mcSuit["fla_txtSuitLvl"]);
         m_mcSuit.buttonMode = true;
         m_mcSuit.addEventListener("mouseOut",suitMouseOut);
         m_mcSuit.addEventListener("mouseOver",suitMouseOver);
         m_btnBag = m_mainView["fla_btnBag"];
         m_btnBag.addEventListener("click",onBagClick);
         m_gridVec = new Vector.<SoulMentalMethodGrid>();
         _loc1_ = 1;
         while(_loc1_ < 9)
         {
            _loc2_ = new SoulMentalMethodGrid(_loc1_,m_mainView["fla_mcGrid" + _loc1_]);
            m_gridVec.push(_loc2_);
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         updateMentalMehtodInfo();
         updateStrenthLvlInfo();
      }
      
      public function updateMentalMehtodInfo() : void
      {
      }
      
      public function updateStrenthLvlInfo() : void
      {
         var _loc4_:SoulMentalMethodGrid = null;
         var _loc2_:String = null;
         var _loc1_:MentalMethodData = null;
         var _loc3_:int = 0;
         _loc3_ = 1;
         while(_loc3_ < 9)
         {
            _loc4_ = m_gridVec[_loc3_ - 1];
            _loc2_ = SoulModel.getInstance().curShowSoul.ball.mentalMethodList[_loc3_ - 1];
            if(_loc2_ != "")
            {
               _loc1_ = MentalMethodControl.getInstance().getMentalMethodData(_loc2_);
               _loc4_.setData(_loc1_);
            }
            else
            {
               _loc4_.setData(null);
            }
            _loc3_++;
         }
         m_suitLvl = MentalMethodControl.getInstance().getMentalMethodStrenthenSuitLvl(SoulModel.getInstance().curShowSoul);
         m_txtSuitLv.htmlText = "强化" + m_suitLvl;
      }
      
      private function suitMouseOut(param1:MouseEvent) : void
      {
         this.m_mcSuitTips.visible = false;
      }
      
      private function suitMouseOver(param1:MouseEvent) : void
      {
         var _loc5_:MentalMethodStrenthenXmlData = null;
         this.m_mcSuitTips.visible = true;
         var _loc2_:int = this.m_suitLvl / 5;
         var _loc3_:int = _loc2_ * 5;
         var _loc4_:int = (_loc2_ + 1) * 5;
         this.m_txtCurrLvl.text = _loc3_ + "级";
         this.m_txtAttr1.text = "";
         if(_loc3_ > 0)
         {
            _loc5_ = SoulModel.getInstance().getMentalMethodStrenthen().getValue(_loc3_);
            this.m_txtAttr1.text = getSuitAttrDesc(_loc5_.suitAttr);
         }
         if(_loc4_ >= 100)
         {
            this.m_txtNextLvl.text = "套装已满级";
            this.m_txtAttr2.text = getSuitAttrDesc(_loc5_.suitAttr);
         }
         else
         {
            this.m_txtNextLvl.text = _loc4_ + "级";
            _loc5_ = SoulModel.getInstance().getMentalMethodStrenthen().getValue(_loc4_);
            this.m_txtAttr2.text = getSuitAttrDesc(_loc5_.suitAttr);
         }
      }
      
      private function getSuitAttrDesc(param1:Array) : String
      {
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:String = "";
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc2_ = (param1[_loc4_] as String).split(",");
            _loc3_ = _loc3_ + getEntryByAttr(_loc2_[1]).name + "  " + _loc2_[2] + "\n";
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function getEntryByAttr(param1:String) : MentalMethodAttrXmlData
      {
         var _loc3_:MentalMethodAttrXmlData = null;
         var _loc4_:int = 0;
         var _loc2_:Array = SoulModel.getInstance().getMentalMethodAttr().values();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.attr == param1)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      private function onBagClick(param1:MouseEvent) : void
      {
         MentalMethodControl.getInstance().openPanel();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
   }
}

