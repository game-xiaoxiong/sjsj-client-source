package func.lanternsFestival.ui
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.lanternsFestival.LanternsCityExchangeControl;
   import func.mission.MissionModule;
   import ui.commonComponent.CommonWindow;
   
   public class LanternsCity extends CommonWindow
   {
      
      private var m_mcNameArr:Array = ["fla_mcTavern","fla_mcRiceBall","fla_mcChallenge","fla_mcLanternsRiddle","fla_mcSecrete"];
      
      private var m_cityPointVec:Vector.<CityPointUI> = new Vector.<CityPointUI>();
      
      private var m_missionItemVec:Vector.<LanternsMissionItem> = new Vector.<LanternsMissionItem>();
      
      private var m_btnExchange:SimpleButton;
      
      public function LanternsCity()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         _loc1_ = 0;
         while(_loc1_ < m_mcNameArr.length)
         {
            pushMovingObject(m_mainView[m_mcNameArr[_loc1_]]);
            m_cityPointVec.push(new CityPointUI(m_mainView[m_mcNameArr[_loc1_]],m_mcNameArr[_loc1_]));
            _loc1_++;
         }
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            m_missionItemVec.push(new LanternsMissionItem(m_mainView["fla_taskItem" + _loc2_],_loc2_));
            _loc2_++;
         }
         m_btnExchange = m_mainView["fla_btnExchange"];
         m_btnExchange.addEventListener("click",onBtnExchange);
      }
      
      protected function onBtnExchange(param1:MouseEvent) : void
      {
         LanternsCityExchangeControl.getInstance().openExchangePanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "LanternsCity";
         mainViewClass = "LanternsCity_MainView_Mc";
         exclusiveType = 1;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc1_:int = 0;
         super.updateWhenMainDataChange();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_missionItemVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc1_:int = 0;
         super.updateWhenShow();
         MissionModule.getInstance().taskListVisible = false;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_missionItemVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      override public function windowClose() : void
      {
         MissionModule.getInstance().taskListVisible = true;
         super.windowClose();
      }
   }
}

