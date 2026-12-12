package func.newYear2026
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.theRevenant.TheRevenantControl;
   import ui.commonComponent.CommonWindow;
   
   public class NewYear2026CardSelectPanel extends CommonWindow
   {
      
      private var m_btnSure:SimpleButton;
      
      private var m_itemVec:Vector.<NewYear2026CardSelectItem>;
      
      private var m_txtDesc:TextField;
      
      private var m_playerId:int;
      
      private var m_cardId:int;
      
      public function NewYear2026CardSelectPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_itemVec = new Vector.<NewYear2026CardSelectItem>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_itemVec.push(new NewYear2026CardSelectItem(m_mainView["fla_mc" + (_loc1_ + 1)],_loc1_ + 1));
            _loc1_++;
         }
         m_btnSure = m_mainView["fla_btnSure"];
         m_btnSure.addEventListener("click",onSure);
         m_txtDesc = m_mainView["fla_txtDesc"];
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            m_itemVec[_loc2_].update();
            _loc2_++;
         }
         var _loc4_:String = "小武将";
         m_playerId = TheRevenantControl.getInstance()._selectId;
         m_cardId = NewYear2026Control.getInstance()._selectCardId;
         var _loc1_:Array = NewYear2026Control.getInstance().m_friendList;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            if(m_playerId == _loc1_[_loc3_][0])
            {
               _loc4_ = _loc1_[_loc3_][2];
            }
            _loc3_++;
         }
         m_txtDesc.htmlText = "请选择你要赠送给<font color=\'#FFD060\'>" + _loc4_ + "</font>的福卡";
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         NewYear2026Send.requestSendCard(2,m_playerId,m_cardId);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewYear2026";
         mainViewClass = "SJ_NewYear2026_CardSelect";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         NewYear2026Control.getInstance()._selectCardId = 0;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
   }
}

