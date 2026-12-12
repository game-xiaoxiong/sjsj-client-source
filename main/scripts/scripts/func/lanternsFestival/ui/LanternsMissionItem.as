package func.lanternsFestival.ui
{
   import flash.display.MovieClip;
   import func.lanternsFestival.LanternsCityExchangeControl;
   import func.mission.DataMissionControl;
   import uiComponent.tip.F_itemTip;
   
   public class LanternsMissionItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_itemTip:F_itemTip;
      
      private var m_mcAchieve:MovieClip;
      
      public function LanternsMissionItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_itemTip = new F_itemTip(m_content);
         m_index = param2;
         m_mcAchieve = m_content["fla_mcAchieve"];
         m_mcAchieve.visible = false;
      }
      
      public function update() : void
      {
         var _loc1_:int = LanternsCityExchangeControl.getInstance().getMissionStatus(m_index);
         switch(_loc1_ - 1)
         {
            case 0:
               m_content.visible = false;
               break;
            case 1:
               m_content.visible = true;
               setTip();
               m_mcAchieve.visible = false;
               break;
            case 2:
               m_content.visible = true;
               m_itemTip.tipContent = "已达成";
               m_mcAchieve.visible = true;
         }
      }
      
      private function setTip() : void
      {
         var _loc2_:int = LanternsCityExchangeControl.getInstance().getMissionIdByIndex(m_index);
         var _loc1_:String = DataMissionControl.getInstance().getMissionData(_loc2_).describe;
         m_itemTip.tipContent = _loc1_;
      }
   }
}

