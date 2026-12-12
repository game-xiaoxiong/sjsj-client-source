package func.barracks.godCamp.ui
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import func.barracks.godCamp.GodCampControl;
   import func.kingdom.data.KingdomDataControl;
   import ui.commonComponent.CommonNumberChoose;
   import uiComponent.text.F_label;
   
   public class GodCampDonate extends GodCampBasePanel
   {
      
      private var m_numberChooseVec:Vector.<CommonNumberChoose>;
      
      private var m_btnDonate:GodCampFuncBtn;
      
      private var m_txtDonateValue:F_label;
      
      public function GodCampDonate(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnDonate = new GodCampFuncBtn(m_mainView["fla_btnDonate"],3,this);
         m_numberChooseVec = new Vector.<CommonNumberChoose>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_numberChooseVec.push(new CommonNumberChoose(m_mainView["fla_numberInput" + _loc1_],this,_loc1_));
            m_numberChooseVec[_loc1_ - 1].addEventListener("change",onTextChange);
            _loc1_++;
         }
         m_btnDonate.updateParamArr(m_numberChooseVec[0],m_numberChooseVec[1],m_numberChooseVec[2]);
         m_txtDonateValue = new F_label(m_mainView["fla_txtReward"]);
         m_txtDonateValue.text = "";
      }
      
      private function onTextChange(param1:Event) : void
      {
         var _loc2_:int = GodCampControl.getInstance().countDonate(m_numberChooseVec[0].curNum,m_numberChooseVec[1].curNum,m_numberChooseVec[2].curNum);
         if(m_funcData.myMemberData.donateToday + _loc2_ >= 5000)
         {
            m_txtDonateValue.text = "你今天的贡献值: 5000/5000";
            m_txtDonateValue.bold = true;
         }
         else
         {
            m_txtDonateValue.bold = null;
            m_txtDonateValue.text = "你今天的贡献值: " + m_funcData.myMemberData.donateToday + "/" + 5000;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodCamp";
         mainViewClass = "GodCamp_Donate_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc1_:int = 0;
         super.updateWhenShow();
         var _loc2_:Array = [33,34,36];
         _loc1_ = 0;
         while(_loc1_ < _loc2_.length)
         {
            m_numberChooseVec[_loc1_].curNum = 0;
            m_numberChooseVec[_loc1_].max = KingdomDataControl.getInstance().getRealResNumByType(_loc2_[_loc1_]);
            _loc1_++;
         }
         if(m_funcData.myMemberData.donateToday >= 5000)
         {
            m_txtDonateValue.text = "你今天的贡献值: 5000/5000";
            m_txtDonateValue.bold = true;
         }
         else
         {
            m_txtDonateValue.bold = null;
            m_txtDonateValue.text = "你今天的贡献值: " + m_funcData.myMemberData.donateToday + "/" + 5000;
         }
      }
   }
}

