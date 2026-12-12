package func.tenguCity.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.tenguCity.TenguCityModule;
   import func.tenguCity.data.AchievementConfigData;
   import func.tenguCity.data.AchievementConfigDataItem;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class TenguAwardItemUI
   {
      
      public static const STATUS_UNABLE:int = 1;
      
      public static const STATUS_ENABLE:int = 0;
      
      public static const STATUS_REWARDED:int = 2;
      
      public static const MOJING_ID:int = 30047;
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_gridReward:F_absGrid;
      
      private var m_txtAchievement:F_label;
      
      private var m_btnAward:F_button;
      
      private var m_mcRewarded:MovieClip;
      
      private var m_mcTitle:MovieClip;
      
      private var m_configDataItem:AchievementConfigDataItem;
      
      private var m_type:int = 0;
      
      private var m_achieveStr:String;
      
      public function TenguAwardItemUI(param1:MovieClip, param2:int, param3:int = 0)
      {
         super();
         m_content = param1;
         type = param3;
         m_gridReward = new F_absGrid(0,m_content["fla_mcGridReward"]);
         m_txtAchievement = new F_label(m_content["fla_txtAchievement"]);
         m_txtAchievement.bold = true;
         index = param2;
      }
      
      public function get achieveStr() : String
      {
         return m_achieveStr;
      }
      
      public function set achieveStr(param1:String) : void
      {
         m_achieveStr = param1;
         m_txtAchievement.text = m_achieveStr;
      }
      
      public function set index(param1:int) : void
      {
         m_index = param1;
         m_configDataItem = AchievementConfigData.getInstance().m_moonWarDic[m_index];
         if(m_type == 1)
         {
            updateSpecial();
         }
         else
         {
            updateCustom();
         }
      }
      
      public function updateCustom() : void
      {
         if(m_configDataItem)
         {
            m_gridReward.addOrUpdateIcon(m_configDataItem.prop);
            m_txtAchievement.text = m_configDataItem.startAchieve + "-" + m_configDataItem.endAchieve;
            if(m_configDataItem.startAchieve >= 5000)
            {
               m_txtAchievement.text = ">=" + m_configDataItem.startAchieve;
            }
         }
      }
      
      public function updateSpecial() : void
      {
         var _loc2_:PropBaseData = null;
         updateCustom();
         var _loc1_:int = TenguCityModule.getInstance().tenguAchieveData.tenguYesterdayAchieve;
         m_txtAchievement.text = _loc1_.toString();
         switch(getRewardStatus())
         {
            case 0:
               m_mcTitle.gotoAndStop(m_configDataItem.rewardId + 1);
               m_mcRewarded.visible = false;
               m_btnAward.enabled = true;
               break;
            case 1:
               m_mcTitle.gotoAndStop(1);
               _loc2_ = GameData.g_propList.getProp(30047);
               _loc2_.curHeapNum = 1;
               m_gridReward.addOrUpdateIcon(_loc2_);
               m_mcRewarded.visible = false;
               m_btnAward.enabled = false;
               break;
            case 2:
               m_mcTitle.gotoAndStop(m_configDataItem.rewardId + 1);
               m_mcRewarded.visible = true;
               m_btnAward.enabled = false;
         }
      }
      
      private function getRewardStatus() : int
      {
         if(TenguCityModule.getInstance().tenguAchieveData.tenguYesterdayAchieve == 0)
         {
            return 1;
         }
         if(!DateManage.getInstance().checkPassedTime(TenguCityModule.getInstance().tenguAchieveData.rewardTimeStamp,0))
         {
            return 2;
         }
         return 0;
      }
      
      public function set type(param1:int) : void
      {
         m_type = param1;
         if(m_type == 1)
         {
            m_btnAward = new F_button(m_content["fla_btnAward"]);
            m_btnAward.addEventListener("click",onReward);
            m_mcRewarded = m_content["fla_mcRewarded"];
            m_mcTitle = m_content["fla_mcTitle"];
         }
      }
      
      protected function onReward(param1:MouseEvent) : void
      {
         TenguCityModule.getInstance().prop = m_configDataItem.prop;
         TenguCityModule.getInstance().requestExploitReward(m_index);
      }
   }
}

