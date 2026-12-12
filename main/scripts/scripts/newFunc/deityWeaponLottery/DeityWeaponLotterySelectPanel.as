package newFunc.deityWeaponLottery
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   
   public class DeityWeaponLotterySelectPanel extends CommonWindow
   {
      
      private var m_currentPage:int = -1;
      
      private var m_btnSelect:SimpleButton;
      
      private var m_mcFirstShow:MovieClip;
      
      private var m_mcBtnList:Array;
      
      private var m_rewardArr:Array;
      
      private var m_gunziVec:Vector.<F_absGrid>;
      
      private var m_gunziEffVec:Vector.<MovieClip>;
      
      private var m_index:int;
      
      private var m_txtLuckyScore:TextField;
      
      public function DeityWeaponLotterySelectPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_rewardArr = DeityWeaponLotteryControl.getInstance().getSelectArray();
         m_gunziVec = new Vector.<F_absGrid>();
         m_gunziEffVec = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_gunziVec.push(new F_absGrid(0,m_mainView["fla_grid" + (_loc1_ + 1)]));
            m_gunziVec[_loc1_].buttonMode = true;
            m_gunziVec[_loc1_].addEventListener("click",onItemClick);
            m_gunziEffVec.push(m_mainView["fla_btnselsect" + (_loc1_ + 1)]);
            m_gunziEffVec[_loc1_].gotoAndStop(1);
            m_gunziEffVec[_loc1_].addEventListener("click",onItemClickNew);
            if(m_rewardArr[_loc1_])
            {
               m_gunziVec[_loc1_].addOrUpdateIconByNormalId(m_rewardArr[_loc1_]);
            }
            _loc1_++;
         }
         m_btnSelect = m_mainView["fla_btnSelect"];
         m_btnSelect.addEventListener("click",onExchang);
         m_mcFirstShow = m_mainView["fla_mcFirstShow"];
         m_mcFirstShow.visible = false;
         m_txtLuckyScore = m_mainView["fla_txtLuckyScore"];
         m_txtLuckyScore.visible = false;
      }
      
      public function set isFirstShow(param1:Boolean) : void
      {
         m_mcFirstShow.visible = param1;
      }
      
      private function onItemClick(param1:MouseEvent) : void
      {
         m_index = m_gunziVec.indexOf(F_absGrid(param1.currentTarget));
         m_currentPage = m_index;
         m_txtLuckyScore.visible = true;
         this.update();
         trace("onItemClick:",m_currentPage);
      }
      
      private function onItemClickNew(param1:MouseEvent) : void
      {
         m_index = m_gunziEffVec.indexOf(MovieClip(param1.currentTarget));
         m_currentPage = m_index;
         m_txtLuckyScore.visible = true;
         this.update();
         trace("onItemClickNew:",m_currentPage);
      }
      
      private function onExchang(param1:MouseEvent) : void
      {
         trace("onExchange:",m_currentPage);
         if(m_currentPage != -1)
         {
            DeityWeaponLotterySend.requestDeityWeaponLotterySelect(m_currentPage + 1);
            hide();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("还未选择大奖");
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DeityWeaponLottery";
         mainViewClass = "DeityWeaponLotterySelectPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         var _loc1_:int = 0;
         super.hide();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_gunziEffVec[_loc1_].gotoAndStop(1);
            _loc1_++;
         }
         m_currentPage = -1;
         m_txtLuckyScore.visible = false;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         if(DeityWeaponLotteryControl.getInstance().m_bigReward)
         {
            m_mcFirstShow.visible = false;
         }
         else
         {
            m_mcFirstShow.visible = true;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_gunziEffVec[_loc1_].gotoAndStop(1);
            _loc1_++;
         }
         m_gunziEffVec[m_index].gotoAndStop(2);
         m_txtLuckyScore.text = "当前选中大奖最大幸运值：" + int(m_rewardArr[m_index][int(m_rewardArr[m_index].length - 1)]);
      }
   }
}

