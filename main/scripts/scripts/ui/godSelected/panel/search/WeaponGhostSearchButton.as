package ui.godSelected.panel.search
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.godSelected.GodSelectedControl;
   import uiComponent.tip.F_itemTip;
   
   public class WeaponGhostSearchButton
   {
      
      public static const SEARCH_TYPE_POWER:int = 3;
      
      public static const SEARCH_TYPE_COPPER:int = 2;
      
      public static const SEARCH_TYPE_GOLD:int = 1;
      
      public static const TIPS_ARR:Array = ["消耗1灵玉\n进行器魂召唤！","","消耗50灵石\n进行器魂召唤！"];
      
      public static const TIPS_ARR5:Array = ["消耗5灵玉\n进行器魂召唤！","","消耗250灵石\n进行器魂召唤！"];
      
      private var m_content:MovieClip;
      
      private var m_type:int;
      
      private var m_btnSearch:SimpleButton;
      
      private var m_btnSearch5:SimpleButton;
      
      private var m_mcOpen:MovieClip;
      
      private var m_mcIdle:MovieClip;
      
      private var m_tip:F_itemTip;
      
      private var m_tip5:F_itemTip;
      
      private var m_txtLottery:TextField;
      
      public function WeaponGhostSearchButton(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_type = param2;
         initUI();
      }
      
      public function get type() : int
      {
         return m_type;
      }
      
      public function setTimes(param1:int, param2:int) : void
      {
      }
      
      private function initUI() : void
      {
         m_mcOpen = m_content["fla_mcOpen"] as MovieClip;
         m_mcIdle = m_content["fla_mcIdle"] as MovieClip;
         m_btnSearch = m_content["fla_btnSearch"] as SimpleButton;
         m_btnSearch5 = m_content["fla_btnSearch5"] as SimpleButton;
         m_txtLottery = m_content["fla_txtLottery"];
         m_mcOpen.addEventListener("complete",stopMC_Open);
         m_btnSearch.addEventListener("click",onSearch);
         m_btnSearch5.addEventListener("click",onSearch5);
         var _loc1_:TextField = m_content["fla_txtCost"] as TextField;
         _loc1_.mouseEnabled = false;
         _loc1_.text = GodSelectedControl.SEARCH_COST[m_type - 1];
         _loc1_.visible = false;
         m_tip = new F_itemTip(m_btnSearch);
         m_tip.tipContent = TIPS_ARR[m_type - 1];
         m_tip5 = new F_itemTip(m_btnSearch5);
         m_tip5.tipContent = TIPS_ARR5[m_type - 1];
         this.stopMC_Idle();
         this.resetMC_Open();
      }
      
      public function setSearchMode(param1:Boolean) : void
      {
         m_btnSearch.visible = !param1;
         m_btnSearch5.visible = param1;
      }
      
      public function updateLotteryText() : void
      {
         if(m_type == 1)
         {
            m_txtLottery.text = "再召唤" + GodSelectedControl.getInstance().m_lotteryGold + "次必得金色器魂";
         }
         else
         {
            m_txtLottery.text = "再召唤" + GodSelectedControl.getInstance().m_lotteryPurple + "次必得紫色器魂";
         }
      }
      
      public function stopMC_Idle() : void
      {
         m_mcIdle.gotoAndStop(1);
      }
      
      public function playMC_Idle() : void
      {
         m_mcIdle.play();
      }
      
      public function stopMC_Open(param1:Event = null) : void
      {
         m_mcOpen.stop();
         GodSelectedControl.getInstance().openSearchLotteryByNum(GodSelectedControl.getInstance().searchLotteryNum,"QiHunlottery");
         this.resetMC_Open();
      }
      
      private function resetMC_Open() : void
      {
         m_mcOpen.gotoAndStop(1);
         m_mcOpen.visible = false;
         m_mcIdle.visible = true;
      }
      
      private function onSearch(param1:MouseEvent) : void
      {
         setSearchBtn(false);
         GodSelectedControl.getInstance().startSearch(m_type,1);
      }
      
      private function onSearch5(param1:MouseEvent) : void
      {
         setSearchBtn(false);
         GodSelectedControl.getInstance().startSearch(m_type,5);
      }
      
      public function setSearchBtn(param1:Boolean) : void
      {
         m_btnSearch.enabled = param1;
         m_btnSearch.mouseEnabled = param1;
         m_btnSearch5.enabled = param1;
         m_btnSearch5.mouseEnabled = param1;
      }
      
      public function startMC_Open() : void
      {
         m_mcOpen.play();
         m_mcOpen.visible = true;
         m_mcIdle.visible = false;
      }
   }
}

