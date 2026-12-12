package newFunc.becomeStronger
{
   import data.soul.SoulModel;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class BecomeStrongerPanel extends CommonWindow
   {
      
      private var m_gridVec:Vector.<StrongerItemGrid>;
      
      private var m_vecChannelBtn:Vector.<F_button>;
      
      private var m_list:Array;
      
      private var m_txtCombat:F_label;
      
      private var m_channel:int = 1;
      
      public function BecomeStrongerPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:StrongerItemGrid = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         super.abs_initChildrenName();
         m_mainView.y = 35;
         m_mainView.x = 315;
         m_gridVec = new Vector.<StrongerItemGrid>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            _loc2_ = new StrongerItemGrid(_loc1_,m_mainView["fla_mcItem" + _loc1_]);
            m_gridVec.push(_loc2_);
            _loc1_++;
         }
         m_txtCombat = new F_label(this.m_mainView["fla_txtCombat"]);
         m_vecChannelBtn = new Vector.<F_button>();
         _loc1_ = 1;
         while(_loc1_ < 3)
         {
            m_vecChannelBtn.push(new F_button(m_mainView["fla_btnChannel" + _loc1_]));
            m_vecChannelBtn[_loc1_ - 1].index = _loc1_;
            m_vecChannelBtn[_loc1_ - 1].addEventListener("click",OnBtnChannelClicked);
            _loc1_++;
         }
         switchChannel(this.m_channel);
      }
      
      private function OnBtnChannelClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         switchChannel(_loc2_.index);
      }
      
      public function switchChannel(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecChannelBtn)
         {
            _loc2_.selected = false;
         }
         if(this.m_channel != param1)
         {
            this.m_channel = param1;
         }
         m_vecChannelBtn[this.m_channel - 1].selected = true;
         this.update();
      }
      
      public function update() : void
      {
         if(this.m_mainView)
         {
            SoulAttrCalculater.getInstance().calcAttr(SoulModel.getInstance().curShowSoul.ball);
            this.m_txtCombat.text = SoulAttrCalculater.getInstance().combat.toString();
            m_list = BecomeStrongerControl.getInstance().getStrongerData(this.m_channel);
            this.refreshView();
         }
      }
      
      private function refreshView() : void
      {
         var _loc3_:StrongerItemGrid = null;
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_gridVec.length)
         {
            _loc3_ = m_gridVec[_loc2_];
            _loc1_ = m_list[_loc2_];
            _loc3_.setData(_loc1_);
            _loc2_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "BecomeStronger";
         mainViewClass = "SJ_BecomeStronger_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.update();
      }
   }
}

