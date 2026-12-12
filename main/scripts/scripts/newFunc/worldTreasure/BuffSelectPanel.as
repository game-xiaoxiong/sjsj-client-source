package newFunc.worldTreasure
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import newFunc.deityWeapon.DeityWeaponControl;
   import newFunc.deityWeapon.DeityWeaponSend;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   
   public class BuffSelectPanel extends CommonWindow
   {
      
      private var m_btnSure:SimpleButton;
      
      private var m_selectVec:Vector.<SimpleButton>;
      
      private var m_buffVec:Vector.<BuffSelectGrid>;
      
      private var m_data:Array;
      
      private var m_selectBuffId:int;
      
      private var m_buffList:Array = [];
      
      public var selectIndex:int;
      
      public function BuffSelectPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:BuffSelectGrid = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 130;
         m_mainView.y = 85;
         m_btnSure = m_mainView["fla_btnSure"];
         m_btnSure.addEventListener("click",onSureClick);
         m_buffVec = new Vector.<BuffSelectGrid>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            _loc2_ = new BuffSelectGrid(_loc1_,m_mainView["fla_mcBuff" + _loc1_]);
            m_buffVec.push(_loc2_);
            _loc1_++;
         }
      }
      
      private function onSureClick(param1:MouseEvent) : void
      {
         if(this.m_selectBuffId == 0)
         {
            PromptControl.getInstance().autoDestroyText("当前还没有选择");
            return;
         }
         DeityWeaponSend.sendSelectBuff(this.m_selectBuffId);
      }
      
      private function onClickBag(param1:MouseEvent) : void
      {
         DeityWeaponControl.getInstance().openBagPanel();
      }
      
      public function update(param1:Array = null) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            m_buffList = param1;
         }
         if(m_mainView)
         {
            _loc2_ = 0;
            while(_loc2_ < m_buffList.length)
            {
               m_buffVec[_loc2_].setData(m_buffList[_loc2_]);
               _loc2_++;
            }
         }
      }
      
      public function selectBuff(param1:int) : void
      {
         var _loc2_:int = 0;
         m_selectBuffId = param1;
         _loc2_ = 0;
         while(_loc2_ < m_buffList.length)
         {
            m_buffVec[_loc2_].showSelect(m_selectBuffId);
            _loc2_++;
         }
      }
      
      public function selectBuffByKeyCode(param1:int) : void
      {
         var _loc2_:int = 0;
         switch(param1 - 65)
         {
            case 0:
               if(this.selectIndex == 3)
               {
                  this.selectIndex = 0;
               }
               this.selectIndex += 1;
               _loc2_ = int(this.m_buffList[this.selectIndex - 1]);
               WorldTreasureControl.getInstance().selectBuff(_loc2_,this.selectIndex);
               break;
            case 9:
               onSureClick(null);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "BuffSelectPanel";
         mainViewClass = "BuffSelect_Main_Panel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override public function hide() : void
      {
         this.selectIndex = 0;
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.update();
      }
   }
}

