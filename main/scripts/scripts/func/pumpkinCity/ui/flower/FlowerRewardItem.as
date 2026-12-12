package func.pumpkinCity.ui.flower
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.pumpkinCity.PumpkinCityModule;
   import func.pumpkinCity.data.FlowerConfigData;
   import func.pumpkinCity.data.FlowerConfigDataItem;
   import func.pumpkinCity.data.PumpkinCityData;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.easing.TweenUtil;
   
   public class FlowerRewardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcJiang:MovieClip;
      
      private var m_mcRewarded:MovieClip;
      
      private var m_txtFlowerNum:F_label;
      
      private var m_gridReward:F_absGrid;
      
      private var m_funcData:PumpkinCityData;
      
      private var m_configDataItem:FlowerConfigDataItem;
      
      private var m_visible:Boolean;
      
      public function FlowerRewardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_funcData = PumpkinCityModule.getInstance().getFuncData();
         m_mcJiang = m_content["fla_mcJiang"];
         m_mcJiang.buttonMode = true;
         m_mcJiang.addEventListener("click",onJiangClick);
         m_mcJiang.visible = false;
         m_mcRewarded = m_content["fla_mcRewarded"];
         m_mcRewarded.visible = false;
         m_gridReward = new F_absGrid(param2,m_content["fla_gridReward"]);
         m_configDataItem = FlowerConfigData.getInstance().getDataItem(m_index);
         if(m_configDataItem)
         {
            m_gridReward.addOrUpdateIcon(m_configDataItem.propVec[0]);
         }
         m_txtFlowerNum = new F_label(m_content["fla_txtFlowerNum"]);
         m_txtFlowerNum.bold = true;
         if(m_configDataItem)
         {
            m_txtFlowerNum.text = m_configDataItem.flowerNum.toString();
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_visible = param1;
         m_content.visible = m_visible;
      }
      
      protected function onJiangClick(param1:MouseEvent) : void
      {
         if(PumpkinCityModule.getInstance().checkPackEnable())
         {
            PumpkinCityModule.getInstance().requestPumpkinReward(m_index);
         }
      }
      
      private function checkRewardEnable() : Boolean
      {
         var _loc1_:int = Math.ceil(m_index / 2);
         return m_funcData.flowerInfo[_loc1_] >= m_configDataItem.flowerNum && m_funcData.flowerRewardInfo[m_index] != 1;
      }
      
      public function update() : void
      {
         updateJiang();
         updateRewarded();
      }
      
      private function updateRewarded() : void
      {
         if(m_funcData.flowerRewardInfo[m_index] == 1)
         {
            m_mcRewarded.visible = true;
         }
         else
         {
            m_mcRewarded.visible = false;
         }
      }
      
      public function disapear() : void
      {
         if(m_content.visible)
         {
            TweenUtil.tweenTo(m_content,1.5,{
               "autoAlpha":0,
               "onComplete":onComplete
            });
         }
      }
      
      private function onComplete(param1:Object) : void
      {
         m_content.visible = false;
      }
      
      private function updateJiang() : void
      {
         if(checkRewardEnable())
         {
            m_mcJiang.visible = true;
         }
         else
         {
            m_mcJiang.visible = false;
         }
      }
   }
}

